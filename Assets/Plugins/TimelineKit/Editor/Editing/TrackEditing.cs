using System;
using System.Linq;
using UnityEngine;

namespace TimelineKit
{
    public static class TrackEditing
    {
        public static Clip AddAction(this Track track, Type type, float time)
        {
            if (!typeof(Clip).IsAssignableFrom(type) || type.IsAbstract || !DirectableAsset.CanAttach(type, track.GetType()))
            {
                return null;
            }

            var category = type.RTGetAttribute<CategoryAttribute>(true);
            if (category != null && track.Clips.Count == 0)
            {
                track.Name = category.category + " Track";
            }

            return InsertClip(track, (Clip)Activator.CreateInstance(type), time);
        }

        public static void DeleteAction(this Track track, Clip clip)
        {
            if (track.Clips.Remove(clip))
            {
                clip.Parent = null;
            }
        }

        public static Clip PasteClip(this Track track, Clip clip, float time)
        {
            return DirectableAsset.CanAttach(clip.GetType(), track.GetType()) ? InsertClip(track, TimelineJson.Clone(clip), time) : null;
        }

        private static Clip InsertClip(Track track, Clip clip, float time)
        {
            clip.Parent = track;
            clip.StartTime = time;
            var next = track.Clips.FirstOrDefault(other => !other.IsSignal && other.StartTime > clip.StartTime);
            if (next != null && !clip.IsSignal)
            {
                clip.EndTime = Mathf.Min(clip.EndTime, next.StartTime);
            }

            track.Clips.Add(clip);
            track.SortClips();
            return clip;
        }

    }
}
