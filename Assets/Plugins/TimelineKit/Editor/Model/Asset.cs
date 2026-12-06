using System;
using System.Collections.Generic;
using UnityEngine;

namespace TimelineKit
{
    [Serializable]
    public abstract class Asset : DirectableAsset, IDirector
    {
        [NonSerialized, HideInInspector]
        private List<Track> tracks = new List<Track>();

        public List<Track> Tracks
        {
            get => tracks;
            set => tracks = value;
        }

        [SerializeField]
        private float length = 5f;

        private readonly List<DirectableAsset> orderedItems = new List<DirectableAsset>();
        public IReadOnlyList<DirectableAsset> directables => orderedItems;

        public float Length
        {
            get => length;
            set => length = Mathf.Max(0.1f, value);
        }

        public void Validate()
        {
            if (float.IsNaN(length) || float.IsInfinity(length))
            {
                throw new InvalidOperationException("The timeline length must be finite.");
            }

            Length = length;
            orderedItems.Clear();
            foreach (var track in Tracks)
            {
                CheckAttachment(track, this);
                track.Parent = this;
                track.SortClips();
                orderedItems.Add(track);
                foreach (var clip in track.Clips)
                {
                    CheckAttachment(clip, track);
                    if (
                        float.IsNaN(clip.StartTime)
                        || float.IsInfinity(clip.EndTime)
                        || float.IsNaN(clip.EndTime)
                        || clip.StartTime < 0
                        || clip.Length < 0
                    )
                    {
                        throw new InvalidOperationException($"Clip '{clip.name}' has an invalid time range.");
                    }

                    clip.Parent = track;
                    orderedItems.Add(clip);
                }
            }
        }

        private static void CheckAttachment(DirectableAsset item, DirectableAsset parent)
        {
            if (item == null || !CanAttach(item.GetType(), parent.GetType()))
            {
                throw new InvalidOperationException($"Invalid child object under '{parent.name}'.");
            }
        }
    }
}
