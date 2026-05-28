using Volo.Abp.Modularity;

namespace MonoOnAbp;

/* Inherit from this class for your domain layer tests. */
public abstract class MonoOnAbpDomainTestBase<TStartupModule> : MonoOnAbpTestBase<TStartupModule>
    where TStartupModule : IAbpModule
{

}
