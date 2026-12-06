using System;
using UnityEngine;

namespace TimelineKit
{
    [AttributeUsage(AttributeTargets.Class, Inherited = false)]
    public sealed class CustomClipDrawerAttribute : Attribute
    {
        public Type ClipType { get; }

        public CustomClipDrawerAttribute(Type clipType) => ClipType = clipType;
    }

    public class ClipDrawer
    {
        public virtual string GetInfo(Clip clip) =>
            clip.GetType().RTGetAttribute<NameAttribute>(true)?.name ?? clip.GetType().Name.SplitCamelCase();

        public virtual void Draw(Clip clip, Rect rect) { }

        public virtual void DrawExternal(Clip clip, Rect left, Rect right) { }
    }

    public abstract class ClipDrawer<TClip> : ClipDrawer
        where TClip : Clip
    {
        public sealed override void Draw(Clip clip, Rect rect) => OnGUI((TClip)clip, rect);

        public sealed override void DrawExternal(Clip clip, Rect left, Rect right) => OnExternalGUI((TClip)clip, left, right);

        protected virtual void OnGUI(TClip clip, Rect rect) { }

        protected virtual void OnExternalGUI(TClip clip, Rect left, Rect right) { }
    }
}
