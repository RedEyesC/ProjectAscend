using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    public static class RetargetSkeletonUtility
    {
        public static Dictionary<string, Transform> BuildPathMap(GameObject model)
        {
            var result = new Dictionary<string, Transform>();
            foreach (var t in model.GetComponentsInChildren<Transform>(true))
            {
                var path = AnimationUtility.CalculateTransformPath(t, model.transform);
                if (result.ContainsKey(path)) throw new InvalidOperationException("骨架存在重复路径: " + path);
                result.Add(path, t);
            }
            return result;
        }
        public static string Normalize(string name)
        {
            name = name.Split('/').Last().Split(':').Last().ToLowerInvariant();
            name = Regex.Replace(name, @"^(mixamorig|bip\d*|biped|armature)[ _-]*", "");
            name = Regex.Replace(name, "[^a-z0-9]", "");
            return name;
        }
        // Semantic names are deliberately exact. Ambiguous candidates are left for the user.
        public static string Semantic(string name)
        {
            var n = Normalize(name);
            if (n == "") return "root";
            string side = "";
            if (n.StartsWith("left")) { side = "l"; n = n.Substring(4); }
            else if (n.StartsWith("right")) { side = "r"; n = n.Substring(5); }
            else if (n.StartsWith("l") && n.Length > 1) { side = "l"; n = n.Substring(1); }
            else if (n.StartsWith("r") && n != "root" && n.Length > 1) { side = "r"; n = n.Substring(1); }
            if (n == "pelvis" || n == "hips") n = "hips";
            else if (n == "thigh" || n == "upleg") n = "upperleg";
            else if (n == "calf" || n == "leg") n = "lowerleg";
            else if (n == "arm") n = "upperarm";
            else if (n == "forearm") n = "lowerarm";
            else if (n == "clavicle" || n == "shoulder") n = "shoulder";
            else if (n == "toebase" || n == "toe0") n = "toe";
            else if (n == "wrist") n = "hand";
            else if (n == "ankle") n = "foot";
            var finger = Regex.Match(n, @"^finger([0-4])([12]?)$");
            if (finger.Success)
                n = new[]{"thumb","index","middle","ring","pinky"}[int.Parse(finger.Groups[1].Value)] +
                    (finger.Groups[2].Value == "" ? 1 : int.Parse(finger.Groups[2].Value) + 1);
            n = n.Replace("handthumb", "thumb").Replace("handindex", "index").Replace("handmiddle", "middle")
                .Replace("handring", "ring").Replace("handpinky", "pinky");
            return side + n;
        }
        public static HashSet<string> AnimatedPaths(IEnumerable<AnimationClip> clips)
        {
            return new HashSet<string>(clips.Where(c => c).SelectMany(AnimationUtility.GetCurveBindings)
                .Where(b => b.type == typeof(Transform) && (b.propertyName.Contains("Rotation") || b.propertyName.Contains("Euler")))
                .Select(b => b.path));
        }
        public static int AutoMatch(RetargetProfile p)
        {
            var s = BuildPathMap(p.sourceModel); var t = BuildPathMap(p.targetModel);
            var animated = AnimatedPaths(p.clips);
            var used = new HashSet<string>(p.mappings.Select(m => m.targetPath));
            foreach (var entry in s.Where(e => e.Key != "" && (animated.Count == 0 || animated.Contains(e.Key))))
            {
                if (p.mappings.Any(m => m.sourcePath == entry.Key)) continue;
                string semantic = Semantic(entry.Value.name);
                var candidates = t.Where(e => e.Key != "" && !used.Contains(e.Key) && Semantic(e.Value.name) == semantic).ToArray();
                // Anbi has a detached export Root: the parent of Pelvis is the actual skeleton root.
                if (semantic == "root") candidates = candidates.Where(e => e.Value.GetComponentsInChildren<Transform>(true).Any(c => Semantic(c.name) == "hips")).ToArray();
                if (candidates.Length != 1) continue;
                p.mappings.Add(new BoneMapping { sourcePath = entry.Key, targetPath = candidates[0].Key, transferPosition = semantic == "hips" });
                used.Add(candidates[0].Key);
            }
            // Match the highest source chest to the highest target chest despite differing spine counts.
            var ss = s.Where(e => Regex.IsMatch(Semantic(e.Value.name), @"^spine\d*$")).OrderBy(e => e.Key.Count(c => c == '/')).ToArray();
            var ts = t.Where(e => Regex.IsMatch(Semantic(e.Value.name), @"^spine\d*$")).OrderBy(e => e.Key.Count(c => c == '/')).ToArray();
            if (ss.Length > 0 && ts.Length > 0)
            {
                var m = p.mappings.Find(x => x.sourcePath == ss.Last().Key);
                if (m != null && !p.mappings.Any(x => x != m && x.targetPath == ts.Last().Key)) m.targetPath = ts.Last().Key;
            }
            GuessRoot(p); EditorUtility.SetDirty(p); return p.mappings.Count;
        }
        public static void GuessRoot(RetargetProfile p)
        {
            var m = p.mappings.FirstOrDefault(x => Semantic(x.sourcePath) == "root") ?? p.mappings.FirstOrDefault(x => Semantic(x.sourcePath) == "hips");
            if (m != null) { p.sourceRoot = m.sourcePath; p.targetRoot = m.targetPath; }
        }
        public static void AutoDetectIK(RetargetProfile p)
        {
            var target = BuildPathMap(p.targetModel);
            foreach (var m in p.mappings)
            {
                string key = Semantic(m.sourcePath);
                if (!(key == "lhand" || key == "rhand" || key == "lfoot" || key == "rfoot") || p.ikChains.Any(c => c.end == m.targetPath)) continue;
                var end = target[m.targetPath]; var lower = end.parent; var upper = lower ? lower.parent : null;
                if (!upper) continue;
                string u = AnimationUtility.CalculateTransformPath(upper, p.targetModel.transform), l = AnimationUtility.CalculateTransformPath(lower, p.targetModel.transform);
                if (!p.mappings.Any(x => x.targetPath == u) || !p.mappings.Any(x => x.targetPath == l)) continue;
                p.ikChains.Add(new IKChain { name = key, sourceEnd = m.sourcePath, upper = u, lower = l, end = m.targetPath, stationaryLock = key.EndsWith("foot"), weight = .7f });
            }
            EditorUtility.SetDirty(p);
        }
        public static List<string> Validate(RetargetProfile p, AnimationClip clip = null)
        {
            var errors = new List<string>();
            if (!p || !p.sourceModel || !p.targetModel) { errors.Add("请选择源与目标模型。"); return errors; }
            if (p.frameRate < 1 || p.frameRate > 240 || float.IsNaN(p.frameRate)) errors.Add("采样率必须在 1–240 范围内。");
            if (p.translationScale <= 0 || float.IsNaN(p.translationScale)) errors.Add("位移比例必须大于零。");
            if (p.mappings.Count == 0) errors.Add("尚未建立映射。");
            var s = BuildPathMap(p.sourceModel); var t = BuildPathMap(p.targetModel);
            foreach (var m in p.mappings) if (!s.ContainsKey(m.sourcePath ?? "\0") || !t.ContainsKey(m.targetPath ?? "\0")) errors.Add("无效映射: " + m.sourcePath + " → " + m.targetPath);
            if (p.mappings.GroupBy(m => m.targetPath).Any(g => g.Count() > 1) || p.mappings.GroupBy(m => m.sourcePath).Any(g => g.Count() > 1)) errors.Add("映射必须一对一，存在重复路径。");
            if (p.rootMotion != RootMotionMode.Disabled && (!s.ContainsKey(p.sourceRoot ?? "\0") || !t.ContainsKey(p.targetRoot ?? "\0"))) errors.Add("Root 路径无效。");
            foreach (var c in p.ikChains.Where(c => c.enabled))
            {
                if (!s.ContainsKey(c.sourceEnd ?? "\0") || new[]{c.upper,c.lower,c.end}.Any(path => !p.mappings.Any(m => m.targetPath == path))) errors.Add("IK 缺少映射: " + c.name);
                else if (t[c.lower].parent != t[c.upper] || t[c.end].parent != t[c.lower]) errors.Add("IK 必须是连续的两段骨链: " + c.name);
                if (!string.IsNullOrEmpty(c.pole) && !t.ContainsKey(c.pole)) errors.Add("IK Pole 路径无效: " + c.name);
                if(c.goalMode==IKGoalMode.Anchor && !t.ContainsKey(c.goalAnchor??"")) errors.Add("IK 目标锚点无效: "+c.name);
                if(c.clearance<0) errors.Add("IK 避让间距不能小于零: "+c.name);
            }
            foreach(var v in p.bodyCapsules.Where(v=>v.enabled))
                if(!t.ContainsKey(v.startBone??"\0") || !t.ContainsKey(v.endBone??"\0") || v.radius<=0 || float.IsNaN(v.radius)) errors.Add("身体避让胶囊无效: "+v.name);
            foreach(var a in p.attachments.Where(a=>a.enabled))
            {
                if(!t.ContainsKey(a.targetPath??"\0") || !t.ContainsKey(a.anchorPath??"")) errors.Add("特殊骨骼路径无效: "+a.targetPath);
                else if(t[a.anchorPath??""].IsChildOf(t[a.targetPath])) errors.Add("特殊骨骼锚点不能是自身或子骨骼: "+a.targetPath);
            }
            if(p.attachments.Where(a=>a.enabled).GroupBy(a=>a.targetPath).Any(g=>g.Count()>1)) errors.Add("特殊骨骼约束存在重复目标。");
            if(errors.Count==0) {try {RetargetCorrections.OrderedAttachments(p,t);} catch(InvalidOperationException e) {errors.Add(e.Message);}}
            if (clip)
            {
                if (clip.isHumanMotion) errors.Add("当前支持 Generic Transform 曲线，请使用 Generic 导入的源动画。");
                var paths = AnimatedPaths(new[]{clip});
                if (!paths.Any(s.ContainsKey)) errors.Add("动画曲线路径与 Source Model 不匹配: " + clip.name);
                else if (paths.Any(path => !s.ContainsKey(path))) errors.Add("动画包含源模型不存在的旋转路径: " + clip.name);
            }
            return errors;
        }
    }
}
