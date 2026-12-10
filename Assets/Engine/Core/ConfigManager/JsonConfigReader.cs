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
        private readonly Dictionary<string, object> _cache = new Dictionary<string, object>();

        public JsonConfigReader(string dir)
        {
            _dir = dir;
        }

        public object GetTable(string tableName)
        {
            if (_cache.TryGetValue(tableName, out var tree))
            {
                return tree;
            }

            var path = Path.Combine(_dir, tableName + ".json");
            if (!File.Exists(path))
            {
                return null;
            }

            var value = MiniJson.Parse(File.ReadAllText(path));
            _cache[tableName] = value;
            return value;
        }
    }
}
