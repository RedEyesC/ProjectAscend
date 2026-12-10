namespace GameFramework.Config
{
    /// <summary>
    /// 生成配置表的表容器需要实现的接口，供 ConfigManager 按表懒加载。
    /// </summary>
    public interface IConfigTable
    {
        string TableName { get; }

        void Load(object tree);
    }
}
