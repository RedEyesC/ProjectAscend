using System;
using System.Linq;

namespace TimelineKit
{
    public static class AssetEditing
    {
        public static bool CanAddTrack(this Asset asset, Track track)
        {
            return track != null && asset.CanAddTrackOfType(track.GetType());
        }

        public static bool CanAddTrackOfType(this Asset asset, Type type)
        {
            if (type == null || !type.IsSubclassOf(typeof(Track)) || type.IsAbstract)
            {
                return false;
            }

            if (type.IsDefined(typeof(UniqueAttribute), true) && asset.Tracks.FirstOrDefault(t => t.GetType() == type) != null)
            {
                return false;
            }

            return DirectableAsset.CanAttach(type, asset.GetType());
        }

        public static Track AddTrack(this Asset asset, Type type, string trackName = null)
        {
            if (!asset.CanAddTrackOfType(type))
            {
                return null;
            }

            var track = (Track)Activator.CreateInstance(type);
            track.Name = string.IsNullOrEmpty(trackName)
                ? type.RTGetAttribute<NameAttribute>(true)?.name ?? type.Name
                : trackName;
            track.Parent = asset;
            asset.Tracks.Add(track);
            return track;
        }

        public static void DeleteTrack(this Asset asset, Track track)
        {
            if (asset.Tracks.Remove(track))
            {
                track.Parent = null;
            }
        }

        public static bool CanMoveTrack(this Asset asset, Track track, int index)
        {
            if (track?.Parent != asset
                || track.IsLocked || asset.IsLocked || index < 0 || index > asset.Tracks.Count)
            {
                return false;
            }

            var current = asset.Tracks.IndexOf(track);
            return current >= 0 && index != current && index != current + 1;
        }

        public static bool MoveTrack(this Asset asset, Track track, int index)
        {
            if (!asset.CanMoveTrack(track, index))
            {
                return false;
            }

            var current = asset.Tracks.IndexOf(track);
            if (current < index)
            {
                index--;
            }

            asset.Tracks.RemoveAt(current);
            asset.Tracks.Insert(index, track);
            track.Parent = asset;
            return true;
        }

        public static Track PasteTrack(this Asset asset, Track track)
        {
            if (!asset.CanAddTrack(track))
            {
                return null;
            }

            var copy = TimelineJson.Clone(track);
            copy.Parent = asset;
            asset.Tracks.Add(copy);
            return copy;
        }

    }
}
