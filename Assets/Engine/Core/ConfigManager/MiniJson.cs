using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;

namespace GameFramework.Config
{
    /// <summary>
    /// 迷你 JSON 解析器，把 json 解析成 object 树（Dictionary / List / int / string / bool / null）。
    /// 单遍扫描、避免中间字符串分配，思路对齐 LitJson 的 Lexer。
    /// </summary>
    public static class MiniJson
    {
        public static object Parse(string json)
        {
            var reader = new Reader(json);
            var value = reader.ReadValue();
            reader.SkipWhitespace();
            if (!reader.End)
            {
                throw new FormatException("JSON 末尾存在多余字符");
            }

            return value;
        }

        private sealed class Reader
        {
            private readonly string _json;
            private readonly int _length;
            private int _index;

            public Reader(string json)
            {
                _json = json;
                _length = json.Length;
            }

            public bool End => _index >= _length;

            public object ReadValue()
            {
                SkipWhitespace();
                if (End)
                {
                    throw new FormatException("JSON 内容为空");
                }

                switch (_json[_index])
                {
                    case '{':
                        return ReadObject();
                    case '[':
                        return ReadArray();
                    case '"':
                        return ReadString();
                    case 't':
                        ReadLiteral("true");
                        return true;
                    case 'f':
                        ReadLiteral("false");
                        return false;
                    case 'n':
                        ReadLiteral("null");
                        return null;
                    default:
                        return ReadNumber();
                }
            }

            private Dictionary<object, object> ReadObject()
            {
                var dict = new Dictionary<object, object>();
                _index++; // {
                SkipWhitespace();
                if (TryConsume('}'))
                {
                    return dict;
                }

                while (true)
                {
                    SkipWhitespace();
                    if (_json[_index] != '"')
                    {
                        throw new FormatException("JSON 对象的键必须是字符串");
                    }

                    var key = ReadString();
                    SkipWhitespace();
                    Expect(':');
                    dict[key] = ReadValue();
                    SkipWhitespace();
                    if (TryConsume('}'))
                    {
                        break;
                    }

                    Expect(',');
                }

                return dict;
            }

            private List<object> ReadArray()
            {
                var list = new List<object>();
                _index++; // [
                SkipWhitespace();
                if (TryConsume(']'))
                {
                    return list;
                }

                while (true)
                {
                    list.Add(ReadValue());
                    SkipWhitespace();
                    if (TryConsume(']'))
                    {
                        break;
                    }

                    Expect(',');
                }

                return list;
            }

            private string ReadString()
            {
                _index++; // "
                var start = _index;
                StringBuilder sb = null;

                while (true)
                {
                    if (_index >= _length)
                    {
                        throw new FormatException("JSON 字符串未闭合");
                    }

                    var c = _json[_index++];
                    if (c == '"')
                    {
                        return sb == null ? _json.Substring(start, _index - 1 - start) : sb.ToString();
                    }

                    if (c == '\\')
                    {
                        if (sb == null)
                        {
                            sb = new StringBuilder();
                            sb.Append(_json, start, _index - 1 - start);
                        }

                        AppendEscape(sb);
                    }
                    else if (sb != null)
                    {
                        sb.Append(c);
                    }
                }
            }

            private void AppendEscape(StringBuilder sb)
            {
                if (_index >= _length)
                {
                    throw new FormatException("JSON 转义不完整");
                }

                var esc = _json[_index++];
                switch (esc)
                {
                    case '"':
                        sb.Append('"');
                        break;
                    case '\\':
                        sb.Append('\\');
                        break;
                    case '/':
                        sb.Append('/');
                        break;
                    case 'n':
                        sb.Append('\n');
                        break;
                    case 'r':
                        sb.Append('\r');
                        break;
                    case 't':
                        sb.Append('\t');
                        break;
                    case 'b':
                        sb.Append('\b');
                        break;
                    case 'f':
                        sb.Append('\f');
                        break;
                    case 'u':
                        sb.Append(ReadUnicode());
                        break;
                    default:
                        throw new FormatException("未知 JSON 转义字符");
                }
            }

            private char ReadUnicode()
            {
                if (_index + 4 > _length)
                {
                    throw new FormatException("JSON unicode 转义不完整");
                }

                var value = 0;
                for (var i = 0; i < 4; i++)
                {
                    value <<= 4;
                    var c = _json[_index++];
                    if (c >= '0' && c <= '9')
                    {
                        value |= c - '0';
                    }
                    else if (c >= 'a' && c <= 'f')
                    {
                        value |= c - 'a' + 10;
                    }
                    else if (c >= 'A' && c <= 'F')
                    {
                        value |= c - 'A' + 10;
                    }
                    else
                    {
                        throw new FormatException("无效的 JSON unicode 转义");
                    }
                }

                return (char)value;
            }

            private object ReadNumber()
            {
                var start = _index;
                while (_index < _length)
                {
                    var c = _json[_index];
                    if ((c >= '0' && c <= '9') || c == '-' || c == '+' || c == '.' || c == 'e' || c == 'E')
                    {
                        _index++;
                    }
                    else
                    {
                        break;
                    }
                }

                var text = _json.Substring(start, _index - start);
                if (text.Length == 0)
                {
                    throw new FormatException("无效的 JSON 数字");
                }

                if (int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out var i))
                {
                    return i;
                }

                if (double.TryParse(text, NumberStyles.Float, CultureInfo.InvariantCulture, out var d))
                {
                    return d;
                }

                throw new FormatException("无效的 JSON 数字");
            }

            private void ReadLiteral(string literal)
            {
                for (var i = 0; i < literal.Length; i++)
                {
                    if (_index + i >= _length || _json[_index + i] != literal[i])
                    {
                        throw new FormatException("无效的 JSON 字面量");
                    }
                }

                _index += literal.Length;
            }

            public void SkipWhitespace()
            {
                while (_index < _length)
                {
                    var c = _json[_index];
                    if (c == ' ' || c == '\t' || c == '\n' || c == '\r')
                    {
                        _index++;
                    }
                    else
                    {
                        break;
                    }
                }
            }

            private bool TryConsume(char c)
            {
                if (_index < _length && _json[_index] == c)
                {
                    _index++;
                    return true;
                }

                return false;
            }

            private void Expect(char c)
            {
                if (_index >= _length || _json[_index] != c)
                {
                    throw new FormatException($"缺少字符 '{c}'");
                }

                _index++;
            }
        }
    }
}
