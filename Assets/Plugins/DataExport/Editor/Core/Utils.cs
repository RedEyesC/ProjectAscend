using System.Collections.Generic;

namespace DataExport
{
    public static class Utils
    {
        /// <summary>
        /// 将路径分隔符统一为 "/"。
        /// </summary>
        public static string StandardizePath(string path)
        {
            return path.Replace('\\', '/');
        }

        /// <summary>
        /// 拆分 "子表名@文件路径" 形式。
        /// 例如 "Sheet1@天赋.xlsx" 返回 ("天赋.xlsx", "Sheet1")。
        /// 无 @ 时子表名为 null。
        /// </summary>
        public static (string File, string SheetName) SplitFileAndSheetName(string url)
        {
            int sheetSepIndex = url.IndexOf('@');
            int splitIndex = url.LastIndexOf('/');
            if (sheetSepIndex < 0)
            {
                return (url, null);
            }

            var dir = url.Substring(0, splitIndex + 1);
            var fileName = url.Substring(sheetSepIndex + 1);
            var sheetName = url.Substring(splitIndex + 1, sheetSepIndex - splitIndex - 1);

            return (dir + fileName, sheetName);
        }

        /// <summary>
        /// 解析 "-key value" 形式的命令行参数。
        /// </summary>
        public static Dictionary<string, string> ParseArgs(string[] args)
        {
            var result = new Dictionary<string, string>();
            string key = null;

            foreach (var item in args)
            {
                if (item.StartsWith("-"))
                {
                    key = item.TrimStart('-');
                }
                else
                {
                    if (key != null)
                    {
                        result[key] = item;
                        key = null;
                    }
                }
            }

            return result;
        }
    }
}
