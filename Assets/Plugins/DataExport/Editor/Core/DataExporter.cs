using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;

namespace DataExport
{
    public static class DataExporter
    {
        public static void ExportData(Dictionary<string, string> table, List<Record> records, string dataTarget)
        {
            if (dataTarget == "json")
            {
                ExportJson(table, records);
            }
            else if (dataTarget == "bin")
            {
                ExportBin(table, records);
            }
        }

        public static void ExportJson(Dictionary<string, string> table, List<Record> records)
        {
            var x = new Dictionary<object, object>();
            foreach (var record in records)
            {
                DataMerge(record.Data, x);
            }

            var path = table["output"] + ".json";
            var sb = new StringBuilder();
            WriteJson(x, 0, sb);
            WriteAllText(path, sb.ToString());
        }

        public static Dictionary<object, object> DataMerge(object data, Dictionary<object, object> x)
        {
            var dict = data as Dictionary<object, object> ?? throw new InvalidOperationException("合并的数据不是字典结构");

            foreach (var pair in dict)
            {
                if (pair.Value is Dictionary<object, object>)
                {
                    Dictionary<object, object> sub;
                    if (x.TryGetValue(pair.Key, out var existing) && existing is Dictionary<object, object> existingDict)
                    {
                        sub = existingDict;
                    }
                    else
                    {
                        sub = new Dictionary<object, object>();
                    }

                    x[pair.Key] = DataMerge(pair.Value, sub);
                }
                else
                {
                    x[pair.Key] = pair.Value;
                }
            }

            return x;
        }

        public static void ExportBin(Dictionary<string, string> table, List<Record> records)
        {
            var bytes = new List<byte>();

            // 插入版本标志(以00为结尾)
            bytes.AddRange(Encoding.UTF8.GetBytes("DE1.0"));
            bytes.Add(0x00);

            var x = new Dictionary<object, object>();
            foreach (var record in records)
            {
                DataMerge(record.Data, x);
            }

            var binMap = new Dictionary<string, int>();
            Data2Bin(x, binMap, bytes);

            var path = table["output"] + ".bytes";
            WriteAllBytes(path, bytes.ToArray());
        }

        /// <summary>
        /// 返回值为 4 字节大端偏移。
        /// </summary>
        public static object Data2Bin(object data, Dictionary<string, int> binMap, List<byte> bytes)
        {
            var offset = bytes.Count;
            byte[] binData;

            if (data is Dictionary<object, object> dict)
            {
                // 2进制字典结构由1字节的类型定义,2字节的长度定义,4字节的键合集定义,字典长度x(4字节键值索引) 组成
                binData = new byte[] { 0x01 };
                binData = AppendUshort(binData, (ushort)dict.Count);
                var binLen = 7 + dict.Count * 4;

                bytes.InsertRange(offset, new byte[binLen]);

                var keysOffset = (byte[])Data2Bin(new List<object>(dict.Keys), binMap, bytes);
                binData = Concat(binData, keysOffset);

                foreach (var key in dict.Keys)
                {
                    binData = Concat(binData, (byte[])Data2Bin(dict[key], binMap, bytes));
                }

                bytes.RemoveRange(offset, binLen);
            }
            else if (data is List<object> list)
            {
                // 2进制列表结构由1字节的类型定义,2字节的长度定义,列表长度x4字节值索引 组成
                binData = new byte[] { 0x02 };
                binData = AppendUshort(binData, (ushort)list.Count);
                var binLen = 3 + list.Count * 4;

                bytes.InsertRange(offset, new byte[binLen]);

                foreach (var value in list)
                {
                    binData = Concat(binData, (byte[])Data2Bin(value, binMap, bytes));
                }

                bytes.RemoveRange(offset, binLen);
            }
            else if (data is int num)
            {
                // 2进制int结构由1字节的类型定义,4字节的值定义
                binData = new byte[] { 0x03 };
                binData = Concat(binData, IntToBigEndian(num));
            }
            else if (data is string str)
            {
                // 2进制str结构由1字节的类型定义,2字节的长度定义,utf8编码的字符串长度组成
                var strData = Encoding.UTF8.GetBytes(str);
                binData = new byte[] { 0x04 };
                binData = AppendUshort(binData, (ushort)strData.Length);
                binData = Concat(binData, strData);
            }
            else
            {
                throw new InvalidOperationException("未识别的数据类型: " + (data == null ? "null" : data.GetType().Name));
            }

            var binKey = Convert.ToBase64String(binData);
            if (binMap.TryGetValue(binKey, out var existing))
            {
                return IntToBigEndian(existing);
            }

            bytes.InsertRange(offset, binData);
            binMap[binKey] = offset;
            return IntToBigEndian(offset);
        }

        private static void WriteJson(object value, int indent, StringBuilder sb)
        {
            if (value is Dictionary<object, object> dict)
            {
                if (dict.Count == 0)
                {
                    sb.Append("{}");
                    return;
                }

                sb.Append("{" + Environment.NewLine);
                var first = true;
                foreach (var pair in dict)
                {
                    if (!first)
                    {
                        sb.Append("," + Environment.NewLine);
                    }

                    first = false;
                    AppendIndent(sb, indent + 1);
                    sb.Append(JsonKey(pair.Key));
                    sb.Append(": ");
                    WriteJson(pair.Value, indent + 1, sb);
                }

                sb.Append(Environment.NewLine);
                AppendIndent(sb, indent);
                sb.Append('}');
            }
            else if (value is List<object> list)
            {
                if (list.Count == 0)
                {
                    sb.Append("[]");
                    return;
                }

                sb.Append("[" + Environment.NewLine);
                var first = true;
                foreach (var item in list)
                {
                    if (!first)
                    {
                        sb.Append("," + Environment.NewLine);
                    }

                    first = false;
                    AppendIndent(sb, indent + 1);
                    WriteJson(item, indent + 1, sb);
                }

                sb.Append(Environment.NewLine);
                AppendIndent(sb, indent);
                sb.Append(']');
            }
            else if (value is int num)
            {
                sb.Append(num.ToString(CultureInfo.InvariantCulture));
            }
            else if (value is string str)
            {
                sb.Append(JsonString(str));
            }
            else if (value == null)
            {
                sb.Append("null");
            }
            else
            {
                sb.Append(value.ToString());
            }
        }

        private static string JsonKey(object key)
        {
            if (key is int num)
            {
                return "\"" + num.ToString(CultureInfo.InvariantCulture) + "\"";
            }

            return JsonString(key == null ? "null" : key.ToString());
        }

        private static string JsonString(string str)
        {
            var sb = new StringBuilder(str.Length + 2);
            sb.Append('"');

            foreach (var c in str)
            {
                switch (c)
                {
                    case '"':
                        sb.Append("\\\"");
                        break;
                    case '\\':
                        sb.Append("\\\\");
                        break;
                    case '\n':
                        sb.Append("\\n");
                        break;
                    case '\r':
                        sb.Append("\\r");
                        break;
                    case '\t':
                        sb.Append("\\t");
                        break;
                    case '\b':
                        sb.Append("\\b");
                        break;
                    case '\f':
                        sb.Append("\\f");
                        break;
                    default:
                        if (c < 0x20)
                        {
                            sb.Append("\\u").Append(((int)c).ToString("x4"));
                        }
                        else
                        {
                            sb.Append(c);
                        }

                        break;
                }
            }

            sb.Append('"');
            return sb.ToString();
        }

        private static void AppendIndent(StringBuilder sb, int indent)
        {
            for (var i = 0; i < indent; i++)
            {
                sb.Append("  ");
            }
        }

        private static byte[] AppendUshort(byte[] data, ushort value)
        {
            return Concat(data, new[] { (byte)(value >> 8), (byte)(value & 0xFF) });
        }

        private static byte[] IntToBigEndian(int value)
        {
            return new[] { (byte)(value >> 24), (byte)(value >> 16), (byte)(value >> 8), (byte)value };
        }

        private static byte[] Concat(byte[] a, byte[] b)
        {
            var result = new byte[a.Length + b.Length];
            Buffer.BlockCopy(a, 0, result, 0, a.Length);
            Buffer.BlockCopy(b, 0, result, a.Length, b.Length);
            return result;
        }

        private static void WriteAllText(string path, string content)
        {
            EnsureDirectory(path);
            File.WriteAllText(path, content, new UTF8Encoding(false));
        }

        private static void WriteAllBytes(string path, byte[] content)
        {
            EnsureDirectory(path);
            File.WriteAllBytes(path, content);
        }

        private static void EnsureDirectory(string path)
        {
            var dir = Path.GetDirectoryName(path);
            if (!string.IsNullOrEmpty(dir) && !Directory.Exists(dir))
            {
                Directory.CreateDirectory(dir);
            }
        }
    }
}
