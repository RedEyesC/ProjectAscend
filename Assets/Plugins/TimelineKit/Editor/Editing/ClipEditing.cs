namespace TimelineKit
{
    public static class ClipEditing
    {
        public static Clip GetNextClip(this Clip clip)
        {
            return clip.GetNextSibling<Clip>();
        }

        public static void TryMatchSubClipLength(this Clip clip)
        {
            if (clip is ISubClipContainable)
            {
                clip.Length = ((ISubClipContainable)clip).SubClipLength / ((ISubClipContainable)clip).SubClipSpeed;
            }
        }

        public static void TryMatchPreviousSubClipLoop(this Clip clip)
        {
            if (clip is ISubClipContainable)
            {
                clip.Length = (clip as ISubClipContainable).GetPreviousLoopLocalTime();
            }
        }

        public static void TryMatchNexSubClipLoop(this Clip clip)
        {
            if (clip is ISubClipContainable)
            {
                var targetLength = (clip as ISubClipContainable).GetNextLoopLocalTime();
                var nextClip = clip.GetNextClip();
                if (nextClip == null || clip.StartTime + targetLength <= nextClip.StartTime)
                {
                    clip.Length = targetLength;
                }
            }
        }

    }
}
