using System;
using UnityEngine;

namespace TimelineKit
{
    [Serializable]
    public abstract class Clip : DirectableAsset
    {
        [SerializeField]
        private float startTime;

        [SerializeField]
        private float length = 1f;

        [SerializeField]
        private ClipType clipType;

        public virtual ClipType Type
        {
            get => clipType;
            set => clipType = value;
        }

        public bool IsSignal => Type == ClipType.Signal;

        public virtual bool CanResize => !IsSignal;

        public virtual Track Parent
        {
            get => (Track)_parent;
            set => _parent = value;
        }

        public string Name
        {
            get => name;
            set => name = value;
        }

        public override float StartTime
        {
            get => startTime;
            set => startTime = Mathf.Max(value, 0);
        }

        public override float EndTime
        {
            get => StartTime + Length;
            set
            {
                if (EndTime != value)
                {
                    Length = Mathf.Max(value - StartTime, 0);
                }
            }
        }

        public override bool IsActive => Parent != null ? Parent.IsActive : false;

        public override bool IsLocked => Parent != null && Parent.IsLocked;

        public virtual float Length
        {
            get => IsSignal ? 0 : length;
            set
            {
                if (!IsSignal)
                {
                    length = value;
                }
            }
        }

        public bool Crossed(float from, float to) =>
            IsSignal && IsActive && (from < to ? from < StartTime && StartTime <= to : to <= StartTime && StartTime < from);

        // Persist resource-derived durations instead of the obsolete backing value.
        internal void SynchronizeSerializedLength()
        {
            if (!IsSignal && !CanResize)
                length = Length;
        }

        public virtual bool isValid => false;
    }
}
