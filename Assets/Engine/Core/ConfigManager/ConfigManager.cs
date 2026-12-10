using System;
using System.Collections.Generic;
using UnityEngine;

namespace GameFramework.Config
{
    public partial class ConfigManager : GameModule
    {
        private static readonly Dictionary<Type, IConfigTable> _tables = new Dictionary<Type, IConfigTable>();
        private static IConfigReader _reader;

        public override int priority => 7;

        public static T Get<T>()
            where T : IConfigTable, new()
        {
            var type = typeof(T);
            if (_tables.TryGetValue(type, out var cached))
            {
                return (T)cached;
            }

            var table = new T();
            var tree = Reader.GetTable(table.TableName);
            if (tree == null)
            {
                UnityEngine.Debug.LogWarning("配置表加载失败: " + table.TableName);
                return table;
            }

            table.Load(tree);
            _tables[type] = table;
            return table;
        }

        private static IConfigReader Reader
        {
            get
            {
                if (_reader == null)
                {
                    _reader = new JsonConfigReader(Application.dataPath + "/Resource/Config");
                }

                return _reader;
            }
        }

        public override void Start() { }

        public override void Destroy() { }
    }
}
