using System;
using UnityEngine;

namespace TimelineKit
{
    [AttributeUsage(AttributeTargets.Class, Inherited = true)]
    public sealed class TrackHeightAttribute : Attribute
    {
        public float Height { get; }

        public TrackHeightAttribute(float height) => Height = height;
    }

    public static class TimelinePresentation
    {
        public static float GetHeight(this Track track) =>
            Mathf.Max(1, track.GetType().RTGetAttribute<TrackHeightAttribute>(true)?.Height ?? 30f);

        public static string GetInfo(this Track track) =>
            track.GetType().RTGetAttribute<DescriptionAttribute>(true)?.description ?? string.Empty;

        public static Color GetColor(this Track track) => track.Tint.a > 0.1f ? track.Tint : Color.white;

        public static string GetDisplayName(this Clip clip) =>
            string.IsNullOrWhiteSpace(clip.CustomName) ? ClipDrawerRegistry.Get(clip).GetInfo(clip) : clip.CustomName;
    }
}
