using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace DataExport
{
    public static class DataType
    {
        public static object TryParseValue(object value, string type)
        {
            switch (type)
            {
                case "str":
                    return TryParseToString(value);
                case "int":
                    return TryParseToInt(value);
                case "arrayInt":
                    return TryParseToArrayInt(value);
                case "arrayStr":
                    return TryParseToArrayString(value);
                default:
                    throw new InvalidOperationException("识别到未定义数据类型" + type);
            }
        }

        public static string TryParseToString(object value)
        {
            if (value == null)
            {
                return "";
            }

            return value.ToString();
        }

        public static int TryParseToInt(object value)
        {
            if (value == null)
            {
                return 0;
            }

            var text = value.ToString();
            if (int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out var intResult))
            {
                return intResult;
            }

            // 兼容单元格存储为浮点数的情况
            if (double.TryParse(text, NumberStyles.Float, CultureInfo.InvariantCulture, out var doubleResult))
            {
                return (int)doubleResult;
            }

            return int.Parse(text, CultureInfo.InvariantCulture);
        }

        public static List<object> TryParseToArrayInt(object value)
        {
            var arrayInt = new List<object>();
            if (value == null)
            {
                return arrayInt;
            }

            var text = value.ToString().Replace("[", "").Replace("]", "");
            foreach (var item in text.Split(','))
            {
                arrayInt.Add(TryParseToInt(item));
            }

            return arrayInt;
        }

        public static List<object> TryParseToArrayString(object value)
        {
            var arrayString = new List<object>();
            if (value == null)
            {
                return arrayString;
            }

            var text = value.ToString().Replace("[", "").Replace("]", "");
            foreach (var item in text.Split(','))
            {
                arrayString.Add(TryParseToString(item));
            }

            return arrayString;
        }

        public static object TryParseMode(string model, Dictionary<object, object> fields, string index)
        {
            switch (model)
            {
                case "map":
                    return TryParseToMap(fields, index);
                case "list":
                    return TryParseToList(fields, index);
                default:
                    throw new InvalidOperationException("识别到未定义格式类型" + model);
            }
        }

        public static Dictionary<object, object> TryParseToMap(Dictionary<object, object> fields, string index)
        {
            var data = new Dictionary<object, object>();
            foreach (var pair in fields)
            {
                data[pair.Key] = pair.Value;
            }

            return data;
        }

        public static Dictionary<object, object> TryParseToList(Dictionary<object, object> fields, string index)
        {
            var keys = index.Split(',');
            return (Dictionary<object, object>)CreateNestedDict(keys, fields);
        }

        public static object CreateNestedDict(string[] keys, Dictionary<object, object> fields)
        {
            if (keys == null || keys.Length == 0)
            {
                var data = new Dictionary<object, object>();
                foreach (var pair in fields)
                {
                    data[pair.Key] = pair.Value;
                }

                return data;
            }

            var nested = new Dictionary<object, object> { [GetField(fields, keys[0])] = CreateNestedDict(keys.Skip(1).ToArray(), fields) };

            return nested;
        }

        public static object GetField(Dictionary<object, object> fields, string fieldName)
        {
            if (fields.TryGetValue(fieldName, out var value))
            {
                return value;
            }

            throw new InvalidOperationException("识别到未定义主键名" + fieldName);
        }
    }
}
