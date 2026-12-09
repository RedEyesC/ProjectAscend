namespace GameFramework.Config
{
    /// <summary>
    /// 配置读取接口：把 json / bin 解析成 object 树，交给生成代码的表容器 Load。
    /// </summary>
    public interface IConfigReader
    {
        void Load(string[] tableNames);

        object GetTable(string tableName);
    }
}
