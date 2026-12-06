using System;
using System.Collections.Generic;
using UnityEditor;

namespace TimelineKit
{
    public static class ClipDrawerRegistry
    {
        private static readonly Dictionary<Type, ClipDrawer> Drawers = FindDrawers();
        private static readonly Dictionary<Type, ClipDrawer> Resolved = new Dictionary<Type, ClipDrawer>();
        private static readonly ClipDrawer Default = new ClipDrawer();

        public static ClipDrawer Get(Clip clip)
        {
            var type = clip.GetType();
            if (Resolved.TryGetValue(type, out var drawer))
                return drawer;
            for (var current = type; current != null; current = current.BaseType)
            {
                if (!Drawers.TryGetValue(current, out drawer))
                    continue;
                Resolved[type] = drawer;
                return drawer;
            }
            return Resolved[type] = Default;
        }

        private static Dictionary<Type, ClipDrawer> FindDrawers()
        {
            var result = new Dictionary<Type, ClipDrawer>();
            foreach (var type in TypeCache.GetTypesWithAttribute<CustomClipDrawerAttribute>())
            {
                if (type.IsAbstract || type.ContainsGenericParameters || !typeof(ClipDrawer).IsAssignableFrom(type))
                    continue;
                var attribute = type.RTGetAttribute<CustomClipDrawerAttribute>(false);
                if (attribute.ClipType == null || !typeof(Clip).IsAssignableFrom(attribute.ClipType))
                    throw new InvalidOperationException($"Invalid clip drawer target on '{type.FullName}'.");
                if (result.ContainsKey(attribute.ClipType))
                    throw new InvalidOperationException($"Duplicate clip drawers for '{attribute.ClipType.FullName}'.");
                result.Add(attribute.ClipType, (ClipDrawer)Activator.CreateInstance(type));
            }
            return result;
        }
    }
}
