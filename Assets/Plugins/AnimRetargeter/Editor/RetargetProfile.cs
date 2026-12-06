using System;
using System.Collections.Generic;
using UnityEngine;

namespace BlackRail.Retargeting
{
    public enum RootMotionMode { Disabled, Transfer, InPlace }
    public enum CurveInterpolation { Linear, ClampedAuto, Constant }
    public enum IKGoalMode { SourceMotion, TargetFK, Anchor }
    [Serializable] public class BodyCapsule
    {
        public string name="Body", startBone, endBone;
        public bool enabled=true;
        public float radius=.15f;
    }
    [Serializable] public class BoneAttachment
    {
        public bool enabled=true;
        public string targetPath, anchorPath;
        public Vector3 position, rotation, scale=Vector3.one;
    }
    [Serializable] public class BoneMapping
    {
        public string sourcePath, targetPath;
        public Vector3 localRotationOffset;
        public bool transferPosition;
    }
    [Serializable] public class IKChain
    {
        public string name = "Limb", sourceEnd, upper, lower, end, pole;
        public bool enabled = true, preserveEndRotation = true, stationaryLock;
        [Range(0,1)] public float weight = 1;
        public float lockVelocity = .08f, groundTolerance = .06f, unlockDistance = .2f;
        public IKGoalMode goalMode;
        public string goalAnchor;
        public Vector3 goalOffset, poleOffset;
        public bool avoidBody;
        public float clearance=.03f;
    }
    [Serializable] public class ClipExportSettings
    {
        public AnimationClip clip;
        public string outputName;
        public bool overrideLoop, loopTime;
    }
    public class RetargetProfile : ScriptableObject
    {
        public GameObject sourceModel, targetModel;
        public List<AnimationClip> clips = new List<AnimationClip>();
        public List<BoneMapping> mappings = new List<BoneMapping>();
        public List<IKChain> ikChains = new List<IKChain>();
        public List<BodyCapsule> bodyCapsules = new List<BodyCapsule>();
        public List<BoneAttachment> attachments = new List<BoneAttachment>();
        public AnimationClip attachmentReferenceClip;
        public float attachmentReferenceTime;
        public AnimationClip sourceReferencePose, targetReferencePose;
        public float sourceReferenceTime, targetReferenceTime;
        public Vector3 sourceFacingCorrection;
        public bool alignArmAndHandReference = true;
        public RootMotionMode rootMotion = RootMotionMode.Transfer;
        public string sourceRoot, targetRoot;
        public bool exportUnityRootMotion;
        public bool preserveRootHeightAndTilt;
        public bool autoScaleTranslation = true, horizontal = true, vertical = true, transferRootRotation = true;
        public float translationScale = 1, frameRate = 30;
        public CurveInterpolation interpolation = CurveInterpolation.Linear;
        public string outputFolder = "Assets/RetargetedAnimations";
        public List<ClipExportSettings> clipExports = new List<ClipExportSettings>();
        public bool overwriteExistingClips;
    }
}
