using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Text;
using UnityEditor;

namespace DataExport
{
    /// <summary>
    /// 编辑器入口，提供配置表导出的静态方法与右键菜单。
    /// </summary>
    /// <remarks>
    /// 配置表规范：
    /// 1. A1 单元格为定义格，必须以 ## 开头，多个参数用 ## 分隔；
    ///    column 表示纵表，row 表示横表，默认为横表。
    /// 2. 每行 A 列为 tag 格，tag 为 ## 时忽略当前行。
    /// 3. 必须存在 tag 为 ##var 的标题定义行；标题定义行中除 tag 格外，以 ## 开头的列会被忽略。
    /// 4. 支持类型：int、str、arrayInt、arrayStr。
    ///
    /// 生成参数（对应 Run 方法）：
    /// -inputPath  必选，配置表根目录。
    /// -outPath    必选，输出根目录。
    /// -target     必选，配置表名，多个用 | 分隔，如 config1|config2。
    /// -dataTarget 必选，输出格式，支持 json、bin，可同时输出 json|bin。
    /// -conf       可选，配置定义文件；不传时直接以 target 作为表名读取 xlsx，
    ///             并从 A1 的 mode_xxx、index_xxx 读取生成模式与主键。
    ///
    /// 定义文件（-conf）本身也是一张配置表（mode=list，index=name）：
    /// name  指定生成名字。
    /// input 指定读取的配置表文件。
    /// mode  生成格式，支持 list、map。
    /// index list 格式下指定主键，单主键 key1，多主键 key1,key2。
    ///
    /// 调用示例：
    /// ConfigEditorPipeline.Run("Assets/RawData/Config",
    ///     "Assets/Resource/Config",
    ///     "通用配置|文字",
    ///     "json|bin");
    /// </remarks>
    public static class ConfigEditorPipeline
    {
        public static string editorOutPath = "Assets/Resource/Config";
        public static string editorCodePath = "Assets/Engine/Generated/Config";
        public static string editorTarget = "json";
        public static string editorConf = null;

        [MenuItem("Assets/Game Editor/导出配置表", false, 900)]
        private static void ExportSelectedXlsx()
        {
            var targets = new List<string>();
            string inputPath = null;

            foreach (var obj in Selection.objects)
            {
                var path = AssetDatabase.GetAssetPath(obj);
                if (string.IsNullOrEmpty(path) || !string.Equals(Path.GetExtension(path), ".xlsx", StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                if (inputPath == null)
                {
                    inputPath = Path.GetDirectoryName(path);
                }

                targets.Add(Path.GetFileNameWithoutExtension(path));
            }

            if (targets.Count == 0)
            {
                UnityEngine.Debug.LogWarning("请先选中 .xlsx 配置表");
                return;
            }

            Run(inputPath, editorOutPath, editorCodePath, string.Join("|", targets), editorTarget, editorConf);
        }

        [MenuItem("Assets/Game Editor/导出配置表", true)]
        private static bool ExportSelectedXlsxValidate()
        {
            foreach (var obj in Selection.objects)
            {
                var path = AssetDatabase.GetAssetPath(obj);
                if (!string.IsNullOrEmpty(path) && string.Equals(Path.GetExtension(path), ".xlsx", StringComparison.OrdinalIgnoreCase))
                {
                    return true;
                }
            }

            return false;
        }

        public static void Run(string inputPath, string outPath, string codePath, string target, string dataTarget, string conf = null)
        {
            var watch = Stopwatch.StartNew();
            try
            {
                ExportPip.Run(inputPath, outPath, codePath, target, dataTarget, conf);
            }
            catch (Exception e)
            {
                UnityEngine.Debug.LogError(e);
                return;
            }

            watch.Stop();
            var log = new StringBuilder();
            log.AppendLine("运行成功");
            log.AppendLine("配置表: " + target.Replace("|", ", "));
            foreach (var table in target.Split('|'))
            {
                foreach (var font in dataTarget.Split('|'))
                {
                    log.AppendLine("  " + outPath.TrimEnd('/') + "/" + table + (font == "json" ? ".json" : ".bytes"));
                    log.AppendLine("  " + codePath.TrimEnd('/') + "/" + table + ".cs");
                }
            }

            log.Append("消耗时间 " + watch.Elapsed.TotalSeconds.ToString("F6"));
            UnityEngine.Debug.Log(log.ToString());
        }
    }
}
