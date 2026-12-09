using System;
using System.Collections.Generic;

namespace DataExport
{
    public class Cell
    {
        public int Row;
        public int Column;
        public string Value;

        public Cell(int row, int column, string value)
        {
            Row = row;
            Column = column;
            Value = value;
        }
    }

    public class Title
    {
        public string Name;
        public int Index;
        public Dictionary<string, string> SubTitle = new Dictionary<string, string>();

        public Title(string name, int index)
        {
            Name = name;
            Index = index;
            AddSubTitle("value", name);
        }

        public void AddSubTitle(string tag, string value)
        {
            SubTitle[tag] = value;
        }

        public string GetSubTitle(string tag)
        {
            return SubTitle.TryGetValue(tag, out var value) ? value : null;
        }
    }

    public class TitleRow
    {
        public SortedDictionary<int, Title> Titles;
        public List<Cell> Row;
        public string Tag;

        public TitleRow(SortedDictionary<int, Title> titles, List<Cell> row)
        {
            Titles = titles;
            Row = row;
            Tag = GetRowTag();
        }

        public string GetRowTag()
        {
            return Row.Count > 0 ? Row[0].Value : "";
        }
    }

    public class RowColumnSheet
    {
        public string RawUrl;
        public SortedDictionary<int, Title> Titles;
        public string SheetName;
        public List<List<Cell>> Cells;
        public List<TitleRow> Rows = new List<TitleRow>();

        public RowColumnSheet(string rawUrl, string sheetName, SortedDictionary<int, Title> titles, List<List<Cell>> cells)
        {
            RawUrl = rawUrl;
            Titles = titles;
            SheetName = sheetName;
            Cells = cells;

            foreach (var row in cells)
            {
                if (IsBlankRow(row))
                {
                    continue;
                }

                Rows.Add(new TitleRow(titles, row));
            }
        }

        public bool IsBlankRow(List<Cell> row)
        {
            foreach (var title in Titles.Values)
            {
                if (row[title.Index].Value != null)
                {
                    return false;
                }
            }

            return true;
        }
    }

    public class Record
    {
        public Dictionary<object, object> Fields = new Dictionary<object, object>();
        public readonly List<(string Name, string Type)> FieldTypes = new List<(string Name, string Type)>();
        public object Data;

        public Record(TitleRow titleRow, Dictionary<string, string> recordType)
        {
            var titles = titleRow.Titles;
            var row = titleRow.Row;

            foreach (var title in titles.Values)
            {
                var type = title.GetSubTitle("type");
                SetField(title.Name, DataType.TryParseValue(row[title.Index].Value, type));
                FieldTypes.Add((title.Name, type));
            }

            Data = DataType.TryParseMode(recordType["mode"], Fields, recordType["index"]);
        }

        public object GetField(string fieldName)
        {
            return Fields.TryGetValue(fieldName, out var value) ? value : null;
        }

        public void SetField(string fieldName, object value)
        {
            Fields[fieldName] = value;
        }
    }

    public static class DataLoader
    {
        public static List<Record> LoadTableFile(Dictionary<string, string> recordType, string actualFile, string sheetName)
        {
            var datas = new List<Record>();

            var sheets = LoadRawSheets(actualFile, sheetName);
            foreach (var sheet in sheets)
            {
                foreach (var titleRow in sheet.Rows)
                {
                    datas.Add(new Record(titleRow, recordType));
                }
            }

            return datas;
        }

        public static List<string> LoadFileTag(string rawUrl, string sheetName = null)
        {
            var attrList = new List<string>();
            var found = false;

            var sheetNames = XlsxReader.GetSheetNames(rawUrl);
            foreach (var name in sheetNames)
            {
                if (sheetName != null && sheetName != name)
                {
                    continue;
                }

                var grid = XlsxReader.ReadGrid(rawUrl, name);
                var metaStr = grid.Count > 0 && grid[0].Count > 0 ? grid[0][0] : null;

                var state = TryParseMeta(metaStr, attrList);
                if (state < 0)
                {
                    if (sheetName != null)
                    {
                        throw new InvalidOperationException("A1单元格非法配置格式");
                    }

                    continue;
                }

                found = true;
            }

            if (!found)
            {
                throw new InvalidOperationException("A1单元格非法配置格式");
            }

            return attrList;
        }

        public static List<RowColumnSheet> LoadRawSheets(string rawUrl, string sheetName)
        {
            var sheets = new List<RowColumnSheet>();

            var sheetNames = XlsxReader.GetSheetNames(rawUrl);
            foreach (var name in sheetNames)
            {
                if (sheetName != null && sheetName != name)
                {
                    continue;
                }

                var grid = XlsxReader.ReadGrid(rawUrl, name);
                var metaStr = grid.Count > 0 && grid[0].Count > 0 ? grid[0][0] : null;
                var state = TryParseMeta(metaStr);
                if (state < 0)
                {
                    if (sheetName != null)
                    {
                        throw new InvalidOperationException("A1单元格非法配置格式");
                    }

                    continue;
                }

                Console.WriteLine($"正在处理  {rawUrl}  子表: {name}");
                sheets.Add(ParseRawSheet(rawUrl, name, grid));
            }

            return sheets;
        }

        public static RowColumnSheet ParseRawSheet(string rawUrl, string sheetName, List<List<string>> grid)
        {
            var metaStr = grid.Count > 0 && grid[0].Count > 0 ? grid[0][0] : null;
            var state = TryParseMeta(metaStr);
            if (state < 0)
            {
                throw new InvalidOperationException("A1单元格非法配置格式");
            }

            var orientRow = state > 0;
            var cells = ParseRawSheetContent(grid, orientRow);
            var titles = ParseTitle(cells);
            RemoveNotDataRow(cells);

            return new RowColumnSheet(rawUrl, sheetName, titles, cells);
        }

        public static int TryParseMeta(string metaStr, List<string> attrList = null)
        {
            if (string.IsNullOrEmpty(metaStr) || !metaStr.StartsWith("##"))
            {
                return -1;
            }

            var orientRow = 1;

            var attrs = metaStr.Substring(2).Split(new[] { "##" }, StringSplitOptions.None);
            if (attrList != null)
            {
                attrList.AddRange(attrs);
            }

            foreach (var attr in attrs)
            {
                if (attr == "var")
                {
                    continue;
                }

                if (attr == "row")
                {
                    orientRow = 1;
                    continue;
                }

                if (attr == "column")
                {
                    orientRow = 0;
                }
            }

            return orientRow;
        }

        public static List<List<Cell>> ParseRawSheetContent(List<List<string>> grid, bool orientRow)
        {
            var originRows = new List<List<Cell>>();
            var rowIndex = 0;

            foreach (var rowData in grid)
            {
                var row = new List<Cell>();
                for (var i = 0; i < rowData.Count; i++)
                {
                    row.Add(new Cell(rowIndex, i, rowData[i]));
                }

                originRows.Add(row);
                rowIndex++;
            }

            if (orientRow)
            {
                return originRows;
            }

            var maxColumn = 0;
            foreach (var row in originRows)
            {
                maxColumn = Math.Max(row.Count, maxColumn);
            }

            var finalRows = new List<List<Cell>>();
            for (var i = 0; i < maxColumn; i++)
            {
                var row = new List<Cell>();
                for (var j = 0; j < originRows.Count; j++)
                {
                    if (i < originRows[j].Count)
                    {
                        row.Add(originRows[j][i]);
                    }
                    else
                    {
                        row.Add(new Cell(j + 1, i, null));
                    }
                }

                finalRows.Add(row);
            }

            return finalRows;
        }

        public static SortedDictionary<int, Title> ParseTitle(List<List<Cell>> cells)
        {
            var topTitleRowIndex = TryFindTopTitle(cells);
            if (topTitleRowIndex < 0)
            {
                throw new InvalidOperationException("没有定义任何有效 标题行");
            }

            var titles = new SortedDictionary<int, Title>();
            ParseSubTitles(titles, cells, topTitleRowIndex);

            if (titles.Count == 0)
            {
                throw new InvalidOperationException("没有定义任何有效 标题行");
            }

            return titles;
        }

        public static int TryFindTopTitle(List<List<Cell>> cells)
        {
            for (var i = 0; i < cells.Count; i++)
            {
                var row = cells[i];
                if (row.Count == 0)
                {
                    break;
                }

                var rowTag = row[0].Value;
                if (rowTag == null || !rowTag.StartsWith("##"))
                {
                    break;
                }

                var attrs = rowTag.Substring(2).Split(new[] { "##" }, StringSplitOptions.None);
                if (Array.IndexOf(attrs, "var") >= 0)
                {
                    return i;
                }
            }

            return -1;
        }

        public static void ParseSubTitles(SortedDictionary<int, Title> titles, List<List<Cell>> cells, int excelRowIndex)
        {
            var row = cells[excelRowIndex];
            for (var i = 0; i < row.Count; i++)
            {
                var name = row[i].Value;
                if (name == null || IsIgnoreTitle(name))
                {
                    continue;
                }

                titles[i] = new Title(name, i);
            }

            for (var i = excelRowIndex + 1; i < cells.Count; i++)
            {
                row = cells[i];
                if (row.Count == 0)
                {
                    break;
                }

                var rowTag = row[0].Value;
                if (rowTag == null || !rowTag.StartsWith("##"))
                {
                    break;
                }

                var tag = rowTag.Substring(2);
                if (tag == "")
                {
                    break;
                }

                for (var j = 0; j < row.Count; j++)
                {
                    if (titles.ContainsKey(j))
                    {
                        titles[j].AddSubTitle(tag, row[j].Value);
                    }
                }
            }
        }

        public static bool IsIgnoreTitle(string title)
        {
            return title.StartsWith("##");
        }

        public static void RemoveNotDataRow(List<List<Cell>> cells)
        {
            for (var i = cells.Count - 1; i >= 0; i--)
            {
                var row = cells[i];
                if (row.Count == 0 || (row[0].Value != null && row[0].Value.StartsWith("##")))
                {
                    cells.RemoveAt(i);
                }
            }
        }
    }
}
