using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace TimelineKit
{
    [Serializable]
    public abstract class Track : DirectableAsset
    {
        [NonSerialized, HideInInspector]
        private List<Clip> actionClips = new List<Clip>();

        [SerializeField]
        [HideInInspector]
        private bool active = true;

        [SerializeField]
        [HideInInspector]
        private bool isLocked = false;

        [SerializeField]
        private Color color = Color.white;

        public Color Tint
        {
            get => color;
            set => color = value;
        }

        public string Name
        {
            get => name;
            set => name = value;
        }

        public virtual Asset Parent
        {
            get => (Asset)_parent;
            set => _parent = value;
        }

        public override bool IsActive
        {
            get => active;
            set
            {
                if (active != value)
                {
                    active = value;
                }
            }
        }

        public override bool IsLocked
        {
            get => isLocked;
            set => isLocked = value;
        }

        public List<Clip> Clips
        {
            get => actionClips;
            set => actionClips = value;
        }

        public override float StartTime => 0;

        public override float EndTime => Parent != null ? Parent.Length : 0;


        public void SortClips()
        {
            for (var i = 1; i < Clips.Count; i++)
            {
                if (Clips[i].StartTime < Clips[i - 1].StartTime)
                {
                    Clips = Clips.OrderBy(clip => clip.StartTime).ToList();
                    return;
                }
            }
        }

    }
}
