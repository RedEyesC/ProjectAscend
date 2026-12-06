using System;

namespace TimelineKit
{
    [Serializable]
    public struct TimelineAssetReference
    {
        public string guid;
        public long fileId;
    }

    [AttributeUsage(AttributeTargets.Field)]
    public sealed class TimelineAssetReferenceAttribute : Attribute
    {
        public TimelineAssetReferenceAttribute(Type type)
        {
            Type = type;
        }

        public Type Type { get; }
    }
}
