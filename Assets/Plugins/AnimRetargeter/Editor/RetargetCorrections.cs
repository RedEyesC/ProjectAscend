using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    public static class RetargetCorrections
    {
        public static Vector3 OutsideCapsule(Vector3 point,Vector3 start,Vector3 end,float radius,Vector3 fallback)
        {
            Vector3 axis=end-start;
            Vector3 closest=start+axis*(axis.sqrMagnitude>1e-10f?Mathf.Clamp01(Vector3.Dot(point-start,axis)/axis.sqrMagnitude):0);
            Vector3 delta=point-closest;
            if(delta.sqrMagnitude>=radius*radius) return point;
            if(delta.sqrMagnitude<1e-10f) delta=fallback.sqrMagnitude>1e-10f?fallback:Vector3.right;
            return closest+delta.normalized*radius;
        }
        public static BoneAttachment[] OrderedAttachments(RetargetProfile p,Dictionary<string,Transform> bones)
        {
            var pending=p.attachments.Where(a=>a.enabled).ToList();var ordered=new List<BoneAttachment>();
            while(pending.Count>0)
            {
                var next=pending.FirstOrDefault(a=>!pending.Any(b=>b!=a &&
                    (bones[a.anchorPath??""].IsChildOf(bones[b.targetPath]) || bones[a.targetPath].parent && bones[a.targetPath].parent.IsChildOf(bones[b.targetPath]))));
                if(next==null) throw new InvalidOperationException("特殊骨骼约束存在循环依赖。");
                ordered.Add(next);pending.Remove(next);
            }
            return ordered.ToArray();
        }
        public static int CaptureAttachments(RetargetProfile p,string filter)
        {
            if(!p.attachmentReferenceClip || !p.targetModel) throw new InvalidOperationException("请选择目标模型和特殊骨骼参考动画。");
            // Capture in an isolated scene; this never samples the user's scene object or model asset.
            var copy=UnityEngine.Object.Instantiate(p);copy.attachments.Clear();copy.ikChains.Clear();
            try
            {
                using(var ctx=new RetargetContext(copy))
                {
                    p.attachmentReferenceClip.SampleAnimation(ctx.Target,p.attachmentReferenceTime);
                    var paths=AnimationUtility.GetCurveBindings(p.attachmentReferenceClip).Where(b=>b.type==typeof(Transform))
                        .Select(b=>b.path).Distinct().Where(path=>path!="" && path.IndexOf(filter??"",StringComparison.OrdinalIgnoreCase)>=0 &&
                        !p.mappings.Any(m=>m.targetPath==path)).ToArray();
                    if(paths.Any(path=>!ctx.TargetBones.ContainsKey(path))) throw new InvalidOperationException("参考动画与目标模型路径不匹配。");
                    foreach(string path in paths)
                    {
                        var bone=ctx.TargetBones[path];var existing=p.attachments.Find(a=>a.targetPath==path);
                        string parent=bone.parent?AnimationUtility.CalculateTransformPath(bone.parent,ctx.Target.transform):"";
                        string anchor=existing!=null?existing.anchorPath:parent;
                        if(!ctx.TargetBones.ContainsKey(anchor??"")) throw new InvalidOperationException("约束锚点不存在: "+anchor);
                        var at=ctx.TargetBones[anchor??""];
                        if(bone==at || at.IsChildOf(bone)) throw new InvalidOperationException("约束锚点不能是自身或子骨骼: "+path);
                        if(existing==null) {existing=new BoneAttachment{targetPath=path};p.attachments.Add(existing);}
                        existing.anchorPath=anchor;existing.position=at.InverseTransformPoint(bone.position);
                        existing.rotation=(Quaternion.Inverse(at.rotation)*bone.rotation).eulerAngles;existing.scale=bone.localScale;
                    }
                    EditorUtility.SetDirty(p);return paths.Length;
                }
            }
            finally {UnityEngine.Object.DestroyImmediate(copy);}
        }
        public static void AddBodyCompensation(RetargetProfile p)
        {
            RetargetSkeletonUtility.AutoDetectIK(p);
            var map=p.mappings.GroupBy(m=>RetargetSkeletonUtility.Semantic(m.sourcePath)).ToDictionary(g=>g.Key,g=>g.First());
            foreach(var chain in p.ikChains.Where(c=>c.name=="lhand" || c.name=="rhand"))
            {
                chain.enabled=true;chain.goalMode=IKGoalMode.TargetFK;chain.avoidBody=true;chain.weight=1;
                chain.goalOffset=new Vector3(chain.name=="lhand"?-.025f:.025f,0,0);
            }
            BoneMapping hips,neck;
            if(map.TryGetValue("hips",out hips) && map.TryGetValue("neck",out neck) && !p.bodyCapsules.Any(c=>c.name=="Torso"))
                p.bodyCapsules.Add(new BodyCapsule{name="Torso",startBone=hips.targetPath,endBone=neck.targetPath,radius=.16f});
            EditorUtility.SetDirty(p);
        }
    }
}
