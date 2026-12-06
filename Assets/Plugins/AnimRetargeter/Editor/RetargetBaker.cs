using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace BlackRail.Retargeting
{
    // Preview and bake share exactly the same solver and reset every local TRS before sampling.
    public sealed class RetargetContext : IDisposable
    {
        sealed class Pose
        {
            public Transform t; public Vector3 position, scale, worldPosition; public Quaternion rotation, worldRotation;
            public Pose(Transform t) { this.t=t; position=t.localPosition; rotation=t.localRotation; scale=t.localScale; worldPosition=t.position; worldRotation=t.rotation; }
            public void Restore() { t.localPosition=position; t.localRotation=rotation; t.localScale=scale; }
        }
        sealed class Link { public BoneMapping mapping; public Pose source, target; }
        sealed class ChainState
        {
            public IKChain config; public Transform source, upper, lower, end, pole;
            public Vector3 sourceRest, targetRest, previousGoal, lockedGoal; public bool hasPrevious, locked;
        }
        public GameObject Source { get; private set; }
        public GameObject Target { get; private set; }
        public Dictionary<string,Transform> SourceBones { get; private set; }
        public Dictionary<string,Transform> TargetBones { get; private set; }
        public float Scale { get; private set; }
        readonly RetargetProfile profile;
        readonly List<Pose> sourcePose = new List<Pose>(), targetPose = new List<Pose>();
        readonly List<Link> links = new List<Link>();
        readonly List<ChainState> chains = new List<ChainState>();
        Scene scene;
        Pose sourceRoot, targetRoot;
        BoneAttachment[] attachments;
        public RetargetContext(RetargetProfile profile)
        {
            this.profile=profile;
            var errors=RetargetSkeletonUtility.Validate(profile);
            if(errors.Count>0) throw new InvalidOperationException(string.Join("\n", errors));
            scene=EditorSceneManager.NewPreviewScene();
            try
            {
                Source=Clone(profile.sourceModel, "Retarget Source"); Target=Clone(profile.targetModel,"Retarget Target");
                Source.transform.rotation=Quaternion.Euler(profile.sourceFacingCorrection)*Source.transform.rotation;
                if(profile.sourceReferencePose) profile.sourceReferencePose.SampleAnimation(Source,profile.sourceReferenceTime);
                if(profile.targetReferencePose) profile.targetReferencePose.SampleAnimation(Target,profile.targetReferenceTime);
                SourceBones=RetargetSkeletonUtility.BuildPathMap(Source); TargetBones=RetargetSkeletonUtility.BuildPathMap(Target);
                if(profile.alignArmAndHandReference) AlignArmAndHandReference();
                sourcePose.AddRange(SourceBones.Values.Select(t=>new Pose(t))); targetPose.AddRange(TargetBones.Values.Select(t=>new Pose(t)));
                var sp=sourcePose.ToDictionary(p=>p.t); var tp=targetPose.ToDictionary(p=>p.t);
                foreach(var m in profile.mappings.OrderBy(m=>m.targetPath.Count(c=>c=='/')).ThenBy(m=>m.targetPath.Length))
                    links.Add(new Link { mapping=m,source=sp[SourceBones[m.sourcePath]],target=tp[TargetBones[m.targetPath]] });
                float sh=Height(links.Select(l=>l.source.worldPosition)), th=Height(links.Select(l=>l.target.worldPosition));
                Scale=(profile.autoScaleTranslation && sh>.0001f ? th/sh:1)*profile.translationScale;
                if(profile.rootMotion!=RootMotionMode.Disabled) { sourceRoot=sp[SourceBones[profile.sourceRoot]]; targetRoot=tp[TargetBones[profile.targetRoot]]; }
                foreach(var c in profile.ikChains.Where(c=>c.enabled))
                    chains.Add(new ChainState {config=c,source=SourceBones[c.sourceEnd],sourceRest=sp[SourceBones[c.sourceEnd]].worldPosition,
                        targetRest=tp[TargetBones[c.end]].worldPosition,upper=TargetBones[c.upper],lower=TargetBones[c.lower],end=TargetBones[c.end],
                        pole=string.IsNullOrEmpty(c.pole)?null:TargetBones[c.pole]});
                attachments=RetargetCorrections.OrderedAttachments(profile,TargetBones);
            }
            catch { Dispose(); throw; }
        }
        GameObject Clone(GameObject model,string name)
        {
            var go=UnityEngine.Object.Instantiate(model); go.name=name;
            SceneManager.MoveGameObjectToScene(go,scene); go.hideFlags=HideFlags.HideAndDontSave; go.transform.position=Vector3.zero;
            foreach(var a in go.GetComponentsInChildren<Animator>(true)) a.enabled=false;
            foreach(var a in go.GetComponentsInChildren<Animation>(true)) a.enabled=false;
            foreach(var b in go.GetComponentsInChildren<MonoBehaviour>(true)) b.enabled=false;
            return go;
        }
        static float Height(IEnumerable<Vector3> points) { var p=points.ToArray(); return p.Max(x=>x.y)-p.Min(x=>x.y); }
        void AlignArmAndHandReference()
        {
            var semantic=profile.mappings.GroupBy(m=>RetargetSkeletonUtility.Semantic(m.sourcePath))
                .Where(g=>g.Count()==1).ToDictionary(g=>g.Key,g=>g.First());
            foreach(string side in new[]{"l","r"})
            {
                AlignDirection(semantic,side+"shoulder",side+"upperarm");
                AlignDirection(semantic,side+"upperarm",side+"lowerarm");
                AlignDirection(semantic,side+"lowerarm",side+"hand");
                BoneMapping hand,index,middle,pinky;
                if(semantic.TryGetValue(side+"hand",out hand) && semantic.TryGetValue(side+"index1",out index) &&
                   semantic.TryGetValue(side+"middle1",out middle) && semantic.TryGetValue(side+"pinky1",out pinky))
                {
                    Quaternion sf,tf;
                    if(TryPalmFrame(SourceBones[hand.sourcePath],SourceBones[index.sourcePath],SourceBones[middle.sourcePath],SourceBones[pinky.sourcePath],out sf) &&
                       TryPalmFrame(TargetBones[hand.targetPath],TargetBones[index.targetPath],TargetBones[middle.targetPath],TargetBones[pinky.targetPath],out tf))
                        TargetBones[hand.targetPath].rotation=sf*Quaternion.Inverse(tf)*TargetBones[hand.targetPath].rotation;
                }
                foreach(string finger in new[]{"thumb","index","middle","ring","pinky"})
                    for(int i=1;i<3;i++) AlignDirection(semantic,side+finger+i,side+finger+(i+1));
            }
        }
        void AlignDirection(Dictionary<string,BoneMapping> map,string from,string to)
        {
            BoneMapping a,b;if(!map.TryGetValue(from,out a)||!map.TryGetValue(to,out b)) return;
            Vector3 sd=SourceBones[b.sourcePath].position-SourceBones[a.sourcePath].position;
            Vector3 td=TargetBones[b.targetPath].position-TargetBones[a.targetPath].position;
            if(sd.sqrMagnitude>1e-10f && td.sqrMagnitude>1e-10f)
                TargetBones[a.targetPath].rotation=Quaternion.FromToRotation(td,sd)*TargetBones[a.targetPath].rotation;
        }
        public static bool TryPalmFrame(Transform hand,Transform index,Transform middle,Transform pinky,out Quaternion frame)
        {
            Vector3 forward=middle.position-hand.position;
            Vector3 normal=Vector3.Cross(forward,index.position-pinky.position);
            if(forward.sqrMagnitude<1e-10f || normal.sqrMagnitude<1e-12f) {frame=Quaternion.identity;return false;}
            frame=Quaternion.LookRotation(forward,normal);return true;
        }
        public void ResetLocks() { foreach(var c in chains) {c.hasPrevious=false;c.locked=false;} }
        public void Sample(AnimationClip clip,float time,float deltaTime)
        {
            foreach(var p in sourcePose) p.Restore(); foreach(var p in targetPose) p.Restore();
            clip.SampleAnimation(Source,Mathf.Clamp(time,0,clip.length));
            if(targetRoot!=null)
            {
                Vector3 delta=(sourceRoot.t.position-sourceRoot.worldPosition)*Scale;
                if(profile.rootMotion==RootMotionMode.InPlace) delta=Vector3.zero;
                if(!profile.horizontal) {delta.x=0;delta.z=0;} if(!profile.vertical) delta.y=0;
                targetRoot.t.position=targetRoot.worldPosition+delta;
                if(profile.transferRootRotation) targetRoot.t.rotation=sourceRoot.t.rotation*Quaternion.Inverse(sourceRoot.worldRotation)*targetRoot.worldRotation;
                else targetRoot.t.rotation=targetRoot.worldRotation;
            }
            foreach(var l in links)
            {
                if(l.target==targetRoot) {l.target.t.localRotation*=Quaternion.Euler(l.mapping.localRotationOffset);continue;}
                l.target.t.rotation=l.source.t.rotation*Quaternion.Inverse(l.source.worldRotation)*l.target.worldRotation;
                l.target.t.localRotation*=Quaternion.Euler(l.mapping.localRotationOffset);
                if(l.mapping.transferPosition && l.target!=targetRoot)
                    l.target.t.position=l.target.worldPosition+(l.source.t.position-l.source.worldPosition-(profile.rootMotion==RootMotionMode.InPlace && sourceRoot!=null ? sourceRoot.t.position-sourceRoot.worldPosition : Vector3.zero))*Scale;
            }
            foreach(var c in chains)
            {
                Vector3 goal=c.targetRest+(c.source.position-c.sourceRest)*Scale;
                if(c.config.goalMode==IKGoalMode.SourceMotion && profile.rootMotion==RootMotionMode.InPlace && sourceRoot!=null) goal-=(sourceRoot.t.position-sourceRoot.worldPosition)*Scale;
                if(c.config.goalMode==IKGoalMode.TargetFK) goal=c.end.position;
                if(c.config.goalMode==IKGoalMode.Anchor) goal=TargetBones[c.config.goalAnchor??""].position;
                var offsetSpace=c.config.goalMode==IKGoalMode.Anchor?TargetBones[c.config.goalAnchor??""]:Target.transform;
                goal+=offsetSpace.TransformVector(c.config.goalOffset);
                if(c.config.avoidBody)
                {
                    float unit=Target.transform.TransformVector(Vector3.right).magnitude;
                    for(int pass=0;pass<3;pass++) foreach(var capsule in profile.bodyCapsules.Where(v=>v.enabled))
                        goal=RetargetCorrections.OutsideCapsule(goal,TargetBones[capsule.startBone].position,TargetBones[capsule.endBone].position,
                            (capsule.radius+c.config.clearance)*unit,c.end.position-c.upper.position);
                }
                if(c.config.stationaryLock)
                {
                    float velocity=c.hasPrevious && deltaTime>0 ? Vector3.Distance(goal,c.previousGoal)/deltaTime:float.MaxValue;
                    bool grounded=Mathf.Abs(goal.y-c.targetRest.y)<=c.config.groundTolerance;
                    if(c.locked && (!grounded || Vector3.Distance(goal,c.lockedGoal)>c.config.unlockDistance)) c.locked=false;
                    if(!c.locked && grounded && velocity<c.config.lockVelocity) { c.locked=true; c.lockedGoal=goal; }
                    c.previousGoal=goal; c.hasPrevious=true;
                    if(c.locked) goal=c.lockedGoal;
                }
                SolveTwoBoneIK(c.upper,c.lower,c.end,goal,c.pole,c.config.weight,c.config.preserveEndRotation,Target.transform.TransformVector(c.config.poleOffset));
            }
            foreach(var attachment in attachments)
            {
                var bone=TargetBones[attachment.targetPath];var anchor=TargetBones[attachment.anchorPath??""];
                bone.position=anchor.TransformPoint(attachment.position);
                bone.rotation=anchor.rotation*Quaternion.Euler(attachment.rotation);
                bone.localScale=attachment.scale;
            }
        }
        public static void SolveTwoBoneIK(Transform upper,Transform lower,Transform end,Vector3 goal,Transform pole,float weight,bool preserveRotation,Vector3 poleOffset=default(Vector3))
        {
            if(weight<=0) return;
            var ur=upper.rotation; var lr=lower.rotation; var er=end.rotation;
            Vector3 a=upper.position,b=lower.position,c=end.position;
            float ab=Vector3.Distance(a,b),bc=Vector3.Distance(b,c);
            if(ab<1e-6f || bc<1e-6f || (goal-a).sqrMagnitude<1e-10f) return;
            Vector3 dir=(goal-a).normalized;
            float distance=Mathf.Clamp(Vector3.Distance(a,goal),Mathf.Abs(ab-bc)+1e-5f,ab+bc-1e-5f);
            Vector3 bend=Vector3.ProjectOnPlane((pole?pole.position:b)+poleOffset-a,dir).normalized;
            if(bend.sqrMagnitude<.01f) bend=Vector3.ProjectOnPlane(upper.up,dir).normalized;
            if(bend.sqrMagnitude<.01f) bend=Vector3.ProjectOnPlane(upper.right,dir).normalized;
            float along=(ab*ab+distance*distance-bc*bc)/(2*distance);
            Vector3 elbow=a+dir*along+bend*Mathf.Sqrt(Mathf.Max(0,ab*ab-along*along));
            upper.rotation=Quaternion.FromToRotation(b-a,elbow-a)*upper.rotation;
            lower.rotation=Quaternion.FromToRotation(end.position-lower.position,a+dir*distance-lower.position)*lower.rotation;
            var solvedUpper=upper.rotation; var solvedLower=lower.rotation;
            upper.rotation=Quaternion.Slerp(ur,solvedUpper,weight); lower.rotation=Quaternion.Slerp(lr,solvedLower,weight);
            if(preserveRotation) end.rotation=er;
        }
        public string[] RotationPaths { get { return profile.mappings.Select(m=>m.targetPath).Concat(attachments.Select(a=>a.targetPath)).Concat(targetRoot!=null?new[]{profile.targetRoot}:new string[0]).Distinct().ToArray(); } }
        public string[] PositionPaths { get { return profile.mappings.Where(m=>m.transferPosition).Select(m=>m.targetPath).Concat(attachments.Select(a=>a.targetPath)).Concat(targetRoot!=null?new[]{profile.targetRoot}:new string[0]).Distinct().ToArray(); } }
        public string[] ScalePaths {get {return attachments.Select(a=>a.targetPath).Distinct().ToArray();}}
        public void Dispose()
        {
            if(Source) UnityEngine.Object.DestroyImmediate(Source); if(Target) UnityEngine.Object.DestroyImmediate(Target);
            if(scene.IsValid()) EditorSceneManager.ClosePreviewScene(scene);
        }
    }
    public static class RetargetBaker
    {
        public static string GetOutputName(RetargetProfile profile,AnimationClip source)
        {
            var entry=profile.clipExports.FirstOrDefault(e=>e.clip==source);
            string name=entry!=null && !string.IsNullOrWhiteSpace(entry.outputName)
                ? entry.outputName.Trim() : source.name+"_"+profile.targetModel.name;
            foreach(char c in Path.GetInvalidFileNameChars()) name=name.Replace(c,'_');
            return name;
        }
        public static AnimationClip Bake(RetargetProfile profile,AnimationClip source, bool showProgress=true)
        {
            var errors=RetargetSkeletonUtility.Validate(profile,source);
            if(!source) errors.Add("源动画为空。");
            if(errors.Count>0) throw new InvalidOperationException(string.Join("\n",errors));
            var output=new AnimationClip {name=GetOutputName(profile,source),frameRate=profile.frameRate};
            try
            {
                using(var ctx=new RetargetContext(profile))
                {
                    var rotations=ctx.RotationPaths.ToDictionary(p=>p,p=>new[]{new AnimationCurve(),new AnimationCurve(),new AnimationCurve(),new AnimationCurve()});
                    var positions=ctx.PositionPaths.ToDictionary(p=>p,p=>new[]{new AnimationCurve(),new AnimationCurve(),new AnimationCurve()});
                    var scales=ctx.ScalePaths.ToDictionary(p=>p,p=>new[]{new AnimationCurve(),new AnimationCurve(),new AnimationCurve()});
                    var previous=new Dictionary<string,Quaternion>();
                    // FBX durations often carry an epsilon (e.g. 10.000001). Avoid a near-zero final interval.
                    int frames=Mathf.Max(1,Mathf.CeilToInt(source.length*profile.frameRate-.0001f));
                    for(int i=0;i<=frames;i++)
                    {
                        if(showProgress && i%30==0 && EditorUtility.DisplayCancelableProgressBar("重定向 "+source.name,"采样 "+i+"/"+frames,(float)i/frames)) throw new OperationCanceledException("已取消烘焙。");
                        float time=i==frames?source.length:Mathf.Min(i/profile.frameRate,source.length);
                        ctx.Sample(source,time,1/profile.frameRate);
                        foreach(var pair in rotations)
                        {
                            var q=ctx.TargetBones[pair.Key].localRotation.normalized;
                            Quaternion prev;
                            if(previous.TryGetValue(pair.Key,out prev) && Quaternion.Dot(q,prev)<0) q=new Quaternion(-q.x,-q.y,-q.z,-q.w);
                            previous[pair.Key]=q;
                            for(int n=0;n<4;n++) pair.Value[n].AddKey(new Keyframe(time,q[n]));
                        }
                        foreach(var pair in positions) {var p=ctx.TargetBones[pair.Key].localPosition;for(int n=0;n<3;n++) pair.Value[n].AddKey(new Keyframe(time,p[n]));}
                        foreach(var pair in scales) {var p=ctx.TargetBones[pair.Key].localScale;for(int n=0;n<3;n++) pair.Value[n].AddKey(new Keyframe(time,p[n]));}
                    }
                    Write(output,rotations,"m_LocalRotation",profile.interpolation); Write(output,positions,"m_LocalPosition",profile.interpolation);
                    Write(output,scales,"m_LocalScale",profile.interpolation);
                }
                var settings=AnimationUtility.GetAnimationClipSettings(source);
                settings.startTime=0;settings.stopTime=source.length;
                var export=profile.clipExports.FirstOrDefault(e=>e.clip==source);
                if(export!=null && export.overrideLoop) settings.loopTime=export.loopTime;
                AnimationUtility.SetAnimationClipSettings(output,settings);
                if(profile.exportUnityRootMotion && profile.rootMotion==RootMotionMode.Transfer)
                    RetargetRootMotionUtility.Convert(output,profile.targetRoot,profile.preserveRootHeightAndTilt);
                // Quaternion hemisphere continuity was enforced before writing all four synchronized curves.
                return output;
            }
            catch {UnityEngine.Object.DestroyImmediate(output);throw;}
            finally {if(showProgress) EditorUtility.ClearProgressBar();}
        }
        static void Write(AnimationClip clip,Dictionary<string,AnimationCurve[]> curves,string property,CurveInterpolation interpolation)
        {
            var mode=interpolation==CurveInterpolation.Linear?AnimationUtility.TangentMode.Linear:interpolation==CurveInterpolation.Constant?AnimationUtility.TangentMode.Constant:AnimationUtility.TangentMode.ClampedAuto;
            foreach(var pair in curves) for(int n=0;n<pair.Value.Length;n++)
            {
                var curve=pair.Value[n];
                for(int k=0;k<curve.length;k++) {AnimationUtility.SetKeyLeftTangentMode(curve,k,mode);AnimationUtility.SetKeyRightTangentMode(curve,k,mode);}
                AnimationUtility.SetEditorCurve(clip,EditorCurveBinding.FloatCurve(pair.Key,typeof(Transform),property+"."+"xyzw"[n]),curve);
            }
        }
        public static string Save(AnimationClip clip,string folder)
        {
            return Save(clip,folder,false);
        }
        public static string Save(AnimationClip clip,string folder,bool overwriteExisting)
        {
            folder=(folder??"").Replace('\\','/').TrimEnd('/');
            if(folder!="Assets" && !folder.StartsWith("Assets/",StringComparison.Ordinal)) throw new ArgumentException("输出目录必须位于 Assets 下。");
            string full=Path.GetFullPath(folder), assets=Path.GetFullPath(Application.dataPath);
            if(full!=assets && !full.StartsWith(assets+Path.DirectorySeparatorChar,StringComparison.OrdinalIgnoreCase)) throw new ArgumentException("输出目录不能离开 Assets。");
            string current="Assets";
            foreach(var segment in folder.Split('/').Skip(1)) {if(!AssetDatabase.IsValidFolder(current+"/"+segment)) AssetDatabase.CreateFolder(current,segment);current+="/"+segment;}
            string name=clip.name; foreach(char c in Path.GetInvalidFileNameChars()) name=name.Replace(c,'_');
            string path=folder+"/"+name+".anim";
            if(overwriteExisting)
            {
                var existing=AssetDatabase.LoadMainAssetAtPath(path);
                if(existing)
                {
                    if(!(existing is AnimationClip)) throw new InvalidOperationException("输出路径已被非动画资源占用: "+path);
                    if(existing!=clip)
                    {
                        EditorUtility.CopySerialized(clip,existing);
                        // CopySerialized can retain the destination's stale native motion cache.
                        // Rebinding a motion curve rebuilds the runtime Root Motion data before saving.
                        var rootBinding=EditorCurveBinding.FloatCurve("",typeof(Animator),"RootT.z");
                        var rootCurve=AnimationUtility.GetEditorCurve((AnimationClip)existing,rootBinding);
                        if(rootCurve!=null) AnimationUtility.SetEditorCurve((AnimationClip)existing,rootBinding,rootCurve);
                    }
                    EditorUtility.SetDirty(existing);return path;
                }
                if(File.Exists(path)) throw new InvalidOperationException("输出文件存在但无法作为动画读取: "+path);
            }
            else path=AssetDatabase.GenerateUniqueAssetPath(path);
            AssetDatabase.CreateAsset(clip,path);return path;
        }
    }
}

