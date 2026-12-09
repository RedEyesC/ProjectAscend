using System.Collections.Generic;
using System.IO;

namespace GameFramework.Config
{
    /// <summary>
    /// 从本地 json 读取配置（编辑器调试用）。
    /// </summary>
    public sealed class JsonConfigReader : IConfigReader
    {
        private readonly string _dir;
        private readonly Dictionary<string, object> _tables = new Dictionary<string, object>();

        public JsonConfigReader(string dir)
        {
            _dir = dir;
        }

        public void Load(string[] tableNames)
        {
            foreach (var name in tableNames)
            {
                var path = Path.Combine(_dir, name + ".json");
                if (!File.Exists(path))
                {
                    continue;
                }

                _tables[name] = MiniJson.Parse(File.ReadAllText(path));
            }
        }

        public object GetTable(string tableName)
        {
            return _tables.TryGetValue(tableName, out var tree) ? tree : null;
        }
    }
}
