using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    /// <summary>Integration checks using the project's real Generic FBX resources.</summary>
    public static class RetargetVerification
    {
        public static string Run(RetargetProfile original, bool saveClips)
        {
            var p=UnityEngine.Object.Instantiate(original);
            var report=new List<string>();int checks=0;
            Action<bool,string> check=(condition,message)=>{if(!condition) throw new InvalidOperationException("验证失败: "+message);checks++;};
            try
            {
                check(p.targetRoot=="Bip001","选择 Anbi 主骨架而不是独立 Root");
                check(p.mappings.Count>=50,"主体和手指语义映射");
                if(p.alignArmAndHandReference && !p.ikChains.Any(c=>c.enabled && c.name.EndsWith("hand")))
                {
                    var map=p.mappings.ToDictionary(m=>RetargetSkeletonUtility.Semantic(m.sourcePath));
                    foreach(var clip in p.clips) using(var ctx=new RetargetContext(p))
                    for(int sample=0;sample<=4;sample++)
                    {
                        ctx.Sample(clip,clip.length*sample/4,1/p.frameRate);
                        foreach(string side in new[]{"l","r"})
                        {
                            var a=map[side+"upperarm"];var b=map[side+"lowerarm"];var h=map[side+"hand"];
                            check(Vector3.Angle(ctx.SourceBones[b.sourcePath].position-ctx.SourceBones[a.sourcePath].position,ctx.TargetBones[b.targetPath].position-ctx.TargetBones[a.targetPath].position)<.25f,"上臂解剖方向与源一致");
                            check(Vector3.Angle(ctx.SourceBones[h.sourcePath].position-ctx.SourceBones[b.sourcePath].position,ctx.TargetBones[h.targetPath].position-ctx.TargetBones[b.targetPath].position)<.25f,"前臂解剖方向与源一致");
                            var ix=map[side+"index1"];var md=map[side+"middle1"];var pk=map[side+"pinky1"];Quaternion sf,tf;
                            check(RetargetContext.TryPalmFrame(ctx.SourceBones[h.sourcePath],ctx.SourceBones[ix.sourcePath],ctx.SourceBones[md.sourcePath],ctx.SourceBones[pk.sourcePath],out sf) && RetargetContext.TryPalmFrame(ctx.TargetBones[h.targetPath],ctx.TargetBones[ix.targetPath],ctx.TargetBones[md.targetPath],ctx.TargetBones[pk.targetPath],out tf),"掌心参考平面有效");
                            RetargetContext.TryPalmFrame(ctx.TargetBones[h.targetPath],ctx.TargetBones[ix.targetPath],ctx.TargetBones[md.targetPath],ctx.TargetBones[pk.targetPath],out tf);
                            check(Quaternion.Angle(sf,tf)<.25f,"掌心朝向与源一致");
                        }
                    }
                }
                foreach(var clip in p.clips)
                {
                    check(RetargetSkeletonUtility.Validate(p,clip).Count==0,"有效配置 "+clip.name);
                    var baked=RetargetBaker.Bake(p,clip,false);
                    try
                    {
                        check(Mathf.Abs(baked.length-clip.length)<.001f,"完整动画长度 "+clip.name);
                        check(AnimationUtility.GetAnimationClipSettings(baked).loopTime==AnimationUtility.GetAnimationClipSettings(clip).loopTime,"保留循环设置");
                        var bindings=AnimationUtility.GetCurveBindings(baked);
                        using(var ctx=new RetargetContext(p))
                        {
                            var lengths=p.ikChains.Where(c=>c.enabled).ToDictionary(c=>c.name,c=>new[]{Vector3.Distance(ctx.TargetBones[c.upper].position,ctx.TargetBones[c.lower].position),Vector3.Distance(ctx.TargetBones[c.lower].position,ctx.TargetBones[c.end].position)});
                            for(int sample=0;sample<=4;sample++)
                            {
                                ctx.Sample(clip,clip.length*sample/4,1/p.frameRate);
                                foreach(var a in p.attachments.Where(a=>a.enabled))
                                {
                                    var bone=ctx.TargetBones[a.targetPath];var anchor=ctx.TargetBones[a.anchorPath??""];
                                    check(Vector3.Distance(anchor.InverseTransformPoint(bone.position),a.position)<.0001f,"特殊骨骼固定位置 "+a.targetPath);
                                    check(Quaternion.Angle(Quaternion.Inverse(anchor.rotation)*bone.rotation,Quaternion.Euler(a.rotation))<.1f,"特殊骨骼固定旋转");
                                    check(Vector3.Distance(bone.localScale,a.scale)<.0001f,"特殊骨骼固定缩放");
                                }
                                foreach(var c in p.ikChains.Where(c=>c.enabled))
                                {
                                    check(Mathf.Abs(Vector3.Distance(ctx.TargetBones[c.upper].position,ctx.TargetBones[c.lower].position)-lengths[c.name][0])<.0001f,"体型补偿保留上段骨长");
                                    check(Mathf.Abs(Vector3.Distance(ctx.TargetBones[c.lower].position,ctx.TargetBones[c.end].position)-lengths[c.name][1])<.0001f,"体型补偿保留下段骨长");
                                }
                            }
                            check(bindings.All(b=>ctx.TargetBones.ContainsKey(b.path)),"输出曲线均绑定目标骨架");
                            foreach(var b in bindings)
                                check(AnimationUtility.GetEditorCurve(baked,b).keys.All(k=>!float.IsNaN(k.value)&&!float.IsInfinity(k.value)),"有限曲线值");
                            // Reconstruct the stateful solver in frame order and compare .anim playback at exact sample times.
                            int mid=Mathf.FloorToInt(clip.length*p.frameRate*.5f);
                            ctx.ResetLocks();
                            for(int frame=0;frame<=mid;frame++) ctx.Sample(clip,frame/p.frameRate,1/p.frameRate);
                            var expected=ctx.RotationPaths.ToDictionary(path=>path,path=>ctx.TargetBones[path].localRotation);
                            var expectedPositions=ctx.PositionPaths.ToDictionary(path=>path,path=>ctx.TargetBones[path].localPosition);
                            var expectedScales=ctx.ScalePaths.ToDictionary(path=>path,path=>ctx.TargetBones[path].localScale);
                            baked.SampleAnimation(ctx.Target,mid/p.frameRate);
                            foreach(var pair in expected) check(Quaternion.Angle(pair.Value,ctx.TargetBones[pair.Key].localRotation)<.1f,"烘焙旋转回放一致 "+pair.Key);
                            foreach(var pair in expectedPositions) check(Vector3.Distance(pair.Value,ctx.TargetBones[pair.Key].localPosition)<.0001f,"烘焙位置回放一致");
                            foreach(var pair in expectedScales) check(Vector3.Distance(pair.Value,ctx.TargetBones[pair.Key].localScale)<.0001f,"烘焙缩放回放一致");
                        }
                        if(saveClips) report.Add(RetargetBaker.Save(baked,p.outputFolder));
                    }
                    finally {if(!EditorUtility.IsPersistent(baked)) UnityEngine.Object.DestroyImmediate(baked);}
                }
                var test=p.clips.First(c=>c.name=="WalkFwd");
                foreach(RootMotionMode mode in Enum.GetValues(typeof(RootMotionMode)))
                {
                    p.rootMotion=mode;
                    using(var ctx=new RetargetContext(p))
                    {
                        Vector3 rest=ctx.TargetBones[p.targetRoot].position;
                        ctx.Sample(test,.6f,1/p.frameRate);
                        if(mode==RootMotionMode.InPlace) check(Vector3.Distance(rest,ctx.TargetBones[p.targetRoot].position)<.0001f,"In Place 清除根位移");
                        if(mode==RootMotionMode.Disabled) check(!ctx.PositionPaths.Contains(p.targetRoot),"Disabled 不输出根位置曲线");
                    }
                }
                // Analytic IK must reach a reachable target without changing limb lengths.
                var testScene=UnityEditor.SceneManagement.EditorSceneManager.NewPreviewScene();
                var root=new GameObject("IK check");root.hideFlags=HideFlags.HideAndDontSave;
                UnityEngine.SceneManagement.SceneManager.MoveGameObjectToScene(root,testScene);
                var midGo=new GameObject("Mid");var endGo=new GameObject("End");
                try
                {
                    midGo.transform.SetParent(root.transform);midGo.transform.localPosition=new Vector3(1,0,0);
                    endGo.transform.SetParent(midGo.transform);endGo.transform.localPosition=new Vector3(1,0,0);
                    var goal=new Vector3(1,1,0);RetargetContext.SolveTwoBoneIK(root.transform,midGo.transform,endGo.transform,goal,null,1,true);
                    check(Vector3.Distance(endGo.transform.position,goal)<.001f,"Two Bone IK 到达目标");
                    check(Mathf.Abs(Vector3.Distance(root.transform.position,midGo.transform.position)-1)<.0001f,"IK 保留上段长度");
                    check(Mathf.Abs(Vector3.Distance(midGo.transform.position,endGo.transform.position)-1)<.0001f,"IK 保留下段长度");
                }
                finally {UnityEngine.Object.DestroyImmediate(root);UnityEditor.SceneManagement.EditorSceneManager.ClosePreviewScene(testScene);}
                p.mappings.Add(p.mappings[0]);check(RetargetSkeletonUtility.Validate(p).Count>0,"拒绝重复映射");
                check(Vector3.Distance(RetargetCorrections.OutsideCapsule(new Vector3(.05f,.5f,0),Vector3.zero,Vector3.up,.2f,Vector3.right),new Vector3(.2f,.5f,0))<.0001f,"胶囊内部目标推至表面");
                check(RetargetCorrections.OutsideCapsule(new Vector3(.4f,.5f,0),Vector3.zero,Vector3.up,.2f,Vector3.right)==new Vector3(.4f,.5f,0),"胶囊外目标保持不变");
                return checks+" 项检查通过。\n"+string.Join("\n",report);
            }
            finally {UnityEngine.Object.DestroyImmediate(p);AssetDatabase.SaveAssets();}
        }
    }
}
