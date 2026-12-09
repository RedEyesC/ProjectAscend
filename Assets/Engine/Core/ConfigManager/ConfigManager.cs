using Generated.Config;
using UnityEngine;

namespace GameFramework.Config
{
    public class ConfigManager : GameModule
    {
        private static readonly string[] TableNames = { "Text", "Common", "AtkParm" };

        public override int priority => 7;

        public static void LoadConfig()
        {
            IConfigReader reader = Application.isEditor
                ? (IConfigReader)new JsonConfigReader(Application.dataPath + "/Assets/Resource/Config")
                : new BinaryConfigReader();

            reader.Load(TableNames);

            //TextTable.Load(reader.GetTable("Text"));
            //CommonTable.Load(reader.GetTable("Common"));
            //AtkParmTable.Load(reader.GetTable("AtkParm"));
        }

        public override void Start() { }

        public override void Destroy() { }
    }
}
