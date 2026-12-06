using System;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace BlackRail.Retargeting
{
    public static class RetargetExample
    {
        public const string SourcePath="Assets/RawData/Model/Role/common/FemaleMovementAnimsetPro_1.fbx";
        public const string TargetPath="Assets/RawData/Model/Role/Anbi/Avatar_Female_Size02_Anbi_Model.fbx";
        public static RetargetProfile Create()
        {
            const string folder="Assets/RetargetedAnimations";
            var p=ScriptableObject.CreateInstance<RetargetProfile>();p.sourceModel=AssetDatabase.LoadAssetAtPath<GameObject>(SourcePath);p.targetModel=AssetDatabase.LoadAssetAtPath<GameObject>(TargetPath);
            if(!p.sourceModel || !p.targetModel) {UnityEngine.Object.DestroyImmediate(p);throw new InvalidOperationException("未找到 common / Anbi 测试 FBX。");}
            p.clips=AssetDatabase.LoadAllAssetsAtPath(SourcePath).OfType<AnimationClip>().Where(c=>new[]{"Idle","WalkFwd","RunFwd","RotateLeft90"}.Contains(c.name)).ToList();
            RetargetSkeletonUtility.AutoMatch(p);RetargetSkeletonUtility.AutoDetectIK(p);
            // Start with FK + root; enable hand IK only for deliberate contact constraints.
            foreach(var chain in p.ikChains) chain.enabled=chain.name.EndsWith("foot");
            if(!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder("Assets","RetargetedAnimations");
            string path=AssetDatabase.GenerateUniqueAssetPath(folder+"/CommonToAnbi.asset");AssetDatabase.CreateAsset(p,path);AssetDatabase.SaveAssets();Selection.activeObject=p;return p;
        }
    }
}
