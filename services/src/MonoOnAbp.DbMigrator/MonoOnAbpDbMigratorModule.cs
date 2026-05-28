using MonoOnAbp.EntityFrameworkCore;
using Volo.Abp.Autofac;
using Volo.Abp.Modularity;

namespace MonoOnAbp.DbMigrator;

[DependsOn(
    typeof(AbpAutofacModule),
    typeof(MonoOnAbpEntityFrameworkCoreModule),
    typeof(MonoOnAbpApplicationContractsModule)
)]
public class MonoOnAbpDbMigratorModule : AbpModule
{
}
