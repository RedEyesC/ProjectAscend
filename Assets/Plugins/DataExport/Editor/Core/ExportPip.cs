using System.Collections.Generic;

namespace DataExport
{
    public static class ExportPip
    {
        public static void Run(string inputPath, string outPath, string codePath, string target, string dataTarget, string conf)
        {
            var targetPath = inputPath;
            var targets = target;

            var codeTargetPath = codePath;
            var dataTargetPath = outPath;
            var dataTargets = dataTarget;

            Dictionary<string, Dictionary<string, string>> tables;
            if (conf != null)
            {
                tables = LoadSchema(conf, targetPath, dataTargetPath, codeTargetPath);
            }
            else
            {
                tables = LoadSchemaByTarget(targets, targetPath, dataTargetPath, codeTargetPath);
            }

            var recordsByTables = LoadDatas(tables, targets);

            ProcessDataTarget(recordsByTables, dataTargets);

            ProcessCodeTarget(recordsByTables);
        }

        public static Dictionary<string, Dictionary<string, string>> LoadSchema(
            string conf,
            string targetPath,
            string dataTargetPath,
            string codeTargetPath
        )
        {
            var recordType = new Dictionary<string, string>
            {
                ["name"] = "table",
                ["output"] = "",
                ["mode"] = "list",
                ["index"] = "name",
            };

            var tables = new Dictionary<string, Dictionary<string, string>>();

            var (actualFile, sheetName) = Utils.SplitFileAndSheetName(Utils.StandardizePath(conf));
            var records = DataLoader.LoadTableFile(recordType, actualFile, sheetName);

            var dataTarget = Utils.StandardizePath(dataTargetPath);

            foreach (var data in records)
            {
                var temp = new Dictionary<string, string>();
                var name = (string)data.GetField("name");
                temp["name"] = name;
                temp["output"] = dataTarget + "/" + name;
                temp["code"] = codeTargetPath + "/" + name;
                temp["input"] = Utils.StandardizePath(targetPath + "/" + data.GetField("input"));
                temp["mode"] = (string)data.GetField("mode");
                temp["index"] = (string)data.GetField("index");
                tables[name] = temp;
            }

            return tables;
        }

        public static Dictionary<string, Dictionary<string, string>> LoadSchemaByTarget(
            string targets,
            string targetPath,
            string dataTargetPath,
            string codeTargetPath
        )
        {
            var dataTarget = Utils.StandardizePath(dataTargetPath);

            var tables = new Dictionary<string, Dictionary<string, string>>();

            var targetList = targets.Split('|');
            foreach (var target in targetList)
            {
                var input = Utils.StandardizePath(targetPath + "/" + target + ".xlsx");
                var mode = "";
                var index = "";

                var attrs = DataLoader.LoadFileTag(input);

                foreach (var attr in attrs)
                {
                    if (attr.StartsWith("mode_"))
                    {
                        mode = attr.Substring(5);
                    }
                    else if (attr.StartsWith("index_"))
                    {
                        index = attr.Substring(6).Replace("|", ",");
                    }
                }

                var temp = new Dictionary<string, string>
                {
                    ["name"] = target,
                    ["output"] = dataTarget + "/" + target,
                    ["code"] = codeTargetPath + "/" + target,
                    ["input"] = input,
                    ["mode"] = mode,
                    ["index"] = index,
                };

                tables[target] = temp;
            }

            return tables;
        }

        public static List<(Dictionary<string, string> Table, List<Record> Datas)> LoadDatas(
            Dictionary<string, Dictionary<string, string>> tables,
            string targets
        )
        {
            var recordsByTables = new List<(Dictionary<string, string> Table, List<Record> Datas)>();

            var files = targets.Split('|');
            foreach (var file in files)
            {
                var table = tables[file];
                var (actualFile, sheetName) = Utils.SplitFileAndSheetName(table["input"]);
                var datas = DataLoader.LoadTableFile(table, actualFile, sheetName);

                recordsByTables.Add((table, datas));
            }

            return recordsByTables;
        }

        public static void ProcessDataTarget(
            List<(Dictionary<string, string> Table, List<Record> Datas)> recordsByTables,
            string dataTargets
        )
        {
            var fonts = dataTargets.Split('|');
            foreach (var font in fonts)
            {
                foreach (var info in recordsByTables)
                {
                    DataExporter.ExportData(info.Table, info.Datas, font);
                }
            }
        }

        public static void ProcessCodeTarget(List<(Dictionary<string, string> Table, List<Record> Datas)> recordsByTables)
        {
            foreach (var info in recordsByTables)
            {
                CSharpExporter.Export(info.Table, info.Datas);
            }

            CSharpExporter.ExportConfigManager(recordsByTables);
        }
    }
}
