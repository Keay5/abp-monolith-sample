using System.Threading.Tasks;

namespace MonoOnAbp.Data;

public interface IMonoOnAbpDbSchemaMigrator
{
    Task MigrateAsync();
}
