using Volo.Abp.Modularity;

namespace MonoOnAbp;

public abstract class MonoOnAbpApplicationTestBase<TStartupModule> : MonoOnAbpTestBase<TStartupModule>
    where TStartupModule : IAbpModule
{

}
