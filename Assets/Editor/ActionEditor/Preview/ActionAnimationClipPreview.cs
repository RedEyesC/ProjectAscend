using System.Collections.Generic;
using TimelineKit;
using UnityEditor;
using UnityEngine;

namespace GameFramework.Action
{
    [TimelineKit.CustomPreview(typeof(ActionAnimationClip))]
    public class ActionAnimationClipPreview : PreviewBase<ActionAnimationClip>
    {
        private AnimationClip animation;
        private readonly List<EditorCurveBinding> bindings = new List<EditorCurveBinding>();

        public override void SetTarget(DirectableAsset target)
        {
            base.SetTarget(target);
            animation = clip.Animation;
            bindings.Clear();
            if (animation != null)
            {
                bindings.AddRange(AnimationUtility.GetCurveBindings(animation));
                bindings.AddRange(AnimationUtility.GetObjectReferenceCurveBindings(animation));
            }
        }

        public override void Update(float time, float previousTime)
        {
            if (animation != null && Context.Time >= clip.StartTime && Context.Time <= clip.EndTime)
            {
                Context.QueueAnimation(animation, 0, Mathf.Clamp(time, 0, animation.length), bindings);
            }
        }
    }
}
