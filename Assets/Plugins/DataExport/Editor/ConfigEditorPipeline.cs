using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Text;
using UnityEditor;

namespace DataExport
{
    /// <summary>
    /// 编辑器入口。
    /// 例如：
    /// ConfigEditorPipeline.Run("Assets/RawData/Config",
    ///     "Assets/Resource/Config",
    ///     "通用配置|文字",
    ///     "json|bin");
    /// </summary>
    public static class ConfigEditorPipeline
    {
        public static string editorOutPath = "Assets/Resource/Config";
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

            Run(inputPath, editorOutPath, string.Join("|", targets), editorTarget, editorConf);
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

        public static void Run(string inputPath, string outPath, string target, string dataTarget, string conf = null)
        {
            var watch = Stopwatch.StartNew();
            try
            {
                ExportPip.Run(inputPath, outPath, target, dataTarget, conf);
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
                }
            }

            log.Append("消耗时间 " + watch.Elapsed.TotalSeconds.ToString("F6"));
            UnityEngine.Debug.Log(log.ToString());
        }
    }
}
