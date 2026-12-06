using TimelineKit;
using UnityEngine;

namespace GameFramework.Action
{
    public class ActionEventClip : Clip
    {
        [HideInInspector]
        public int EventType;

        [HideInInspector]
        public int EventParam0;

        [HideInInspector]
        public int EventParam1;

        [HideInInspector]
        public int EventParam2;

        public ActionEventClip()
        {
            Type = ClipType.Signal;
        }

        public virtual string EventKey => $"event_{EventType}";

        public int GetParameter(int index)
        {
            switch (index)
            {
                case 0:
                    return EventParam0;
                case 1:
                    return EventParam1;
                case 2:
                    return EventParam2;
                default:
                    return EventParam0;
            }
        }

        public void SetParameter(int index, int value)
        {
            switch (index)
            {
                case 0:
                    EventParam0 = value;
                    break;
                case 1:
                    EventParam1 = value;
                    break;
                case 2:
                    EventParam2 = value;
                    break;
                default:
                    EventParam0 = value;
                    break;
            }
        }

        public override bool isValid => true;
    }

    [Name("攻击事件片段")]
    [System.Serializable]
    [Color(0.95f, 0.62f, 0.25f)]
    [Attachable(typeof(ActionEventTrack))]
    public class ActionAttackEventClip : ActionEventClip
    {
        public ActionAttackEventClip()
        {
            EventType = 1;
            Type = ClipType.Range;
        }

        public override string EventKey => "attack";
    }

    [Name("动画片段")]
    [Color(0.48f, 0.71f, 0.84f)]
    [Attachable(typeof(ActionAnimationTrack))]
    [System.Serializable]
    public class ActionAnimationClip : Clip
    {
        public override ClipType Type
        {
            get => ClipType.Range;
            set { }
        }

        [TimelineAssetReference(typeof(AnimationClip))]
        public TimelineAssetReference anim;

        [System.NonSerialized]
        private AnimationClip resolvedAnimation;

        [System.NonSerialized]
        private TimelineAssetReference resolvedReference;

        public AnimationClip Animation
        {
            get
            {
                if (resolvedAnimation == null || resolvedReference.guid != anim.guid || resolvedReference.fileId != anim.fileId)
                {
                    resolvedReference = anim;
                    resolvedAnimation = AssetStorage.Resolve(anim, typeof(AnimationClip)) as AnimationClip;
                }
                return resolvedAnimation;
            }
        }

        public override bool CanResize => false;

        public override float Length
        {
            get => Animation != null ? Animation.length : base.Length;
            set { }
        }

        [SerializeField, HideInInspector]
        private float blendIn;

        [SerializeField, HideInInspector]
        private float blendOut;

        // Keep authored durations intact while trimming, so cancelling a drag restores them.
        public float BlendIn
        {
            get => Mathf.Min(NonNegativeFinite(blendIn), BlendLength);
            set => blendIn = Mathf.Min(NonNegativeFinite(value), Mathf.Max(0, BlendLength - BlendOut));
        }

        public float BlendOut
        {
            get => Mathf.Min(NonNegativeFinite(blendOut), Mathf.Max(0, BlendLength - BlendIn));
            set => blendOut = Mathf.Min(NonNegativeFinite(value), Mathf.Max(0, BlendLength - BlendIn));
        }

        private float BlendLength => NonNegativeFinite(Length);

        private static float NonNegativeFinite(float value) => float.IsNaN(value) || float.IsInfinity(value) ? 0 : Mathf.Max(0, value);

        public override bool isValid => Animation != null;
    }
}
