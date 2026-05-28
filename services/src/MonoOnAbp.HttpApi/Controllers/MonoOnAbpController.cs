using MonoOnAbp.Localization;
using Volo.Abp.AspNetCore.Mvc;

namespace MonoOnAbp.Controllers;

/* Inherit your controllers from this class.
 */
public abstract class MonoOnAbpController : AbpControllerBase
{
    protected MonoOnAbpController()
    {
        LocalizationResource = typeof(MonoOnAbpResource);
    }
}
