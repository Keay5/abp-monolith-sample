using Volo.Abp.Modularity;

namespace MonoOnAbp;

[DependsOn(
    typeof(MonoOnAbpApplicationModule),
    typeof(MonoOnAbpDomainTestModule)
)]
public class MonoOnAbpApplicationTestModule : AbpModule
{

}
