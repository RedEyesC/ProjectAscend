using TimelineKit;
using UnityEditor;
using UnityEngine;

namespace GameFramework.Action
{
    [CustomClipDrawer(typeof(ActionAnimationClip))]
    public sealed class ActionAnimationClipDrawer : ClipDrawer<ActionAnimationClip>
    {
        protected override void OnGUI(ActionAnimationClip clip, Rect rect)
        {
            if (UnityEngine.Event.current.type != EventType.Repaint || clip.Length <= 0 || rect.width <= 0 || rect.height <= 4)
                return;

            // Leave the clip's colour strip visible below the blend envelope.
            rect.yMax -= 4;
            var inWidth = rect.width * (clip.BlendIn / clip.Length);
            var outWidth = rect.width * (clip.BlendOut / clip.Length);
            var previousColor = Handles.color;
            try
            {
                if (inWidth > 0)
                {
                    DrawBlend(
                        new Vector3(rect.xMin, rect.yMin),
                        new Vector3(rect.xMin, rect.yMax),
                        new Vector3(rect.xMin + inWidth, rect.yMin)
                    );
                }
                if (outWidth > 0)
                {
                    DrawBlend(
                        new Vector3(rect.xMax, rect.yMin),
                        new Vector3(rect.xMax - outWidth, rect.yMin),
                        new Vector3(rect.xMax, rect.yMax)
                    );
                }
            }
            finally
            {
                Handles.color = previousColor;
            }
        }

        private static void DrawBlend(Vector3 corner, Vector3 start, Vector3 end)
        {
            Handles.color = new Color(0, 0, 0, 0.3f);
            Handles.DrawAAConvexPolygon(corner, start, end);
            Handles.color = new Color(1, 1, 1, 0.75f);
            Handles.DrawAAPolyLine(1.5f, start, end);
        }
    }
}
