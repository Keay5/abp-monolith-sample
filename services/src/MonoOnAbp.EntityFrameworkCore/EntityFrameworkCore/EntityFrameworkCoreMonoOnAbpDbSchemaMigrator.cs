using System;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using MonoOnAbp.Data;
using Volo.Abp.DependencyInjection;

namespace MonoOnAbp.EntityFrameworkCore;

public class EntityFrameworkCoreMonoOnAbpDbSchemaMigrator
    : IMonoOnAbpDbSchemaMigrator, ITransientDependency
{
    private readonly IServiceProvider _serviceProvider;

    public EntityFrameworkCoreMonoOnAbpDbSchemaMigrator(IServiceProvider serviceProvider)
    {
        _serviceProvider = serviceProvider;
    }

    public async Task MigrateAsync()
    {
        /* We intentionally resolving the MonoOnAbpDbContext
         * from IServiceProvider (instead of directly injecting it)
         * to properly get the connection string of the current tenant in the
         * current scope.
         */

        await _serviceProvider
            .GetRequiredService<MonoOnAbpDbContext>()
            .Database
            .MigrateAsync();
    }
}
