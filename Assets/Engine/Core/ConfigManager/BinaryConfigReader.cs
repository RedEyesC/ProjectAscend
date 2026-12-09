using System.Collections.Generic;
using GameFramework.Asset;
using GameFramework.Common;
using UnityEngine;

namespace GameFramework.Config
{
    /// <summary>
    /// 从 AssetBundle 读取 .bytes 二进制配置（发布用）。
    /// </summary>
    public sealed class BinaryConfigReader : IConfigReader
    {
        private const string BundleName = "Config";
        private const int FirstOffset = 6;

        private readonly Dictionary<string, object> _tables = new Dictionary<string, object>();

        public void Load(string[] tableNames)
        {
            foreach (var name in tableNames)
            {
                var text = AssetManager.GetAssetObjWithType<TextAsset>(BundleName, name, true);
                if (text == null)
                {
                    continue;
                }

                var buf = new ByteBuffer(text.bytes);
                _tables[name] = ReadValue(buf, FirstOffset);
            }
        }

        public object GetTable(string tableName)
        {
            return _tables.TryGetValue(tableName, out var tree) ? tree : null;
        }

        private static object ReadValue(ByteBuffer buf, int offset)
        {
            var type = buf.ReadByteByPos(offset);
            offset++;

            switch (type)
            {
                case 1:
                {
                    var len = buf.ReadUshort();
                    var keyListOffset = buf.ReadInt();
                    offset += 6;

                    var keys = (List<object>)ReadValue(buf, keyListOffset);

                    var dict = new Dictionary<object, object>();
                    for (var i = 0; i < len; i++)
                    {
                        var key = keys[i];
                        var valueOffset = buf.ReadIntByPos(offset);
                        dict[key] = ReadValue(buf, valueOffset);
                        offset += 4;
                    }

                    return dict;
                }
                case 2:
                {
                    var len = buf.ReadUshort();
                    offset += 2;

                    var list = new List<object>();
                    for (var i = 0; i < len; i++)
                    {
                        var valueOffset = buf.ReadIntByPos(offset);
                        list.Add(ReadValue(buf, valueOffset));
                        offset += 4;
                    }

                    return list;
                }
                case 3:
                    return buf.ReadInt();
                case 4:
                    return buf.ReadString();
                default:
                    return null;
            }
        }
    }
}
