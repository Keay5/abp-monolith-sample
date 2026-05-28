using MonoOnAbp.Localization;
using Volo.Abp.Application.Services;

namespace MonoOnAbp;

/* Inherit your application services from this class.
 */
public abstract class MonoOnAbpAppService : ApplicationService
{
    protected MonoOnAbpAppService()
    {
        LocalizationResource = typeof(MonoOnAbpResource);
    }
}
