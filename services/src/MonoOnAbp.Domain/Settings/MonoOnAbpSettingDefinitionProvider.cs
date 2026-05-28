using Volo.Abp.Settings;

namespace MonoOnAbp.Settings;

public class MonoOnAbpSettingDefinitionProvider : SettingDefinitionProvider
{
    public override void Define(ISettingDefinitionContext context)
    {
        //Define your own settings here. Example:
        //context.Add(new SettingDefinition(MonoOnAbpSettings.MySetting1));
    }
}
