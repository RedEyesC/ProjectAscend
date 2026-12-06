using System.Linq;
using UnityEngine;

namespace TimelineKit
{
    public static class IDirectableExtensions
    {
        public static float GetLength(this DirectableAsset directable)
        {
            return directable.EndTime - directable.StartTime;
        }

        public static float ToLocalTime(this DirectableAsset directable, float time)
        {
            return Mathf.Clamp(time - directable.StartTime, 0, directable.GetLength());
        }

        public static float ToLocalTimeUnclamped(this DirectableAsset directable, float time)
        {
            return time - directable.StartTime;
        }

        public static bool CanScale(this Clip directable) => directable.CanResize;

        public static Clip GetPreviousSibling(this Clip directable)
        {
            if (directable.Parent != null)
            {
                return directable.Parent.Clips.LastOrDefault(d =>
                    d != directable && !d.IsSignal && TimelineTime.IsBefore(d.StartTime, directable.StartTime)
                );
            }

            return null;
        }

        /// <summary>
        /// 返回父对象的下个同级
        /// </summary>
        /// <param name="directable"></param>
        /// <typeparam name="T"></typeparam>
        /// <returns></returns>
        public static T GetNextSibling<T>(this Clip directable)
            where T : Clip
        {
            return (T)GetNextSibling(directable);
        }

        public static Clip GetNextSibling(this Clip directable)
        {
            if (directable.Parent != null)
            {
                return directable.Parent.Clips.FirstOrDefault(d =>
                    d != directable && !d.IsSignal && TimelineTime.IsAfter(d.StartTime, directable.StartTime)
                );
            }

            return null;
        }
    }
}
