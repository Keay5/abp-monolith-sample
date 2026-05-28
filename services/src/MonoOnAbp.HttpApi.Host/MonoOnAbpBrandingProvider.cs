using Microsoft.Extensions.Localization;
using MonoOnAbp.Localization;
using Volo.Abp.DependencyInjection;
using Volo.Abp.Ui.Branding;

namespace MonoOnAbp;

[Dependency(ReplaceServices = true)]
public class MonoOnAbpBrandingProvider : DefaultBrandingProvider
{
    private IStringLocalizer<MonoOnAbpResource> _localizer;

    public MonoOnAbpBrandingProvider(IStringLocalizer<MonoOnAbpResource> localizer)
    {
        _localizer = localizer;
    }

    public override string AppName => _localizer["AppName"];
}
