using TimelineKit;
using UnityEditor;
using UnityEngine;

namespace GameFramework.Action
{
    [CustomInspectors(typeof(ActionAnimationClip), true)]
    public sealed class ActionAnimationClipInspector : ClipInspector<ActionAnimationClip>
    {
        protected override bool ShowClipType => false;

        public override void OnInspectorGUI()
        {
            base.OnInspectorGUI();
            ShowBlendingControls();
        }

        private void ShowBlendingControls()
        {
            var blendIn = EditorTools.TimeSlider(
                new GUIContent("Blend In", "片段起点的淡入时长"),
                action.BlendIn,
                Mathf.Max(0, action.Length - action.BlendOut)
            );
            if (blendIn != action.BlendIn)
                action.BlendIn = blendIn;

            var blendOut = EditorTools.TimeSlider(
                new GUIContent("Blend Out", "片段终点的淡出时长"),
                action.BlendOut,
                Mathf.Max(0, action.Length - action.BlendIn)
            );
            if (blendOut != action.BlendOut)
                action.BlendOut = blendOut;
        }
    }
}
