using System.Threading.Tasks;
using Volo.Abp.DependencyInjection;

namespace MonoOnAbp.Data;

/* This is used if database provider does't define
 * IMonoOnAbpDbSchemaMigrator implementation.
 */
public class NullMonoOnAbpDbSchemaMigrator : IMonoOnAbpDbSchemaMigrator, ITransientDependency
{
    public Task MigrateAsync()
    {
        return Task.CompletedTask;
    }
}
