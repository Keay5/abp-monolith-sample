using Volo.Abp.Modularity;

namespace MonoOnAbp;

[DependsOn(
    typeof(MonoOnAbpDomainModule),
    typeof(MonoOnAbpTestBaseModule)
)]
public class MonoOnAbpDomainTestModule : AbpModule
{

}
