using System;
using System.IO;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;
using Microsoft.Extensions.Configuration;

namespace MonoOnAbp.EntityFrameworkCore;

/* This class is needed for EF Core console commands
 * (like Add-Migration and Update-Database commands) */
public class MonoOnAbpDbContextFactory : IDesignTimeDbContextFactory<MonoOnAbpDbContext>
{
    public MonoOnAbpDbContext CreateDbContext(string[] args)
    {
        var configuration = BuildConfiguration();
        
        MonoOnAbpEfCoreEntityExtensionMappings.Configure();

        // Switch to EF Core MySQL Provider: Volo.Abp.EntityFrameworkCore.MySQL
        // https://abp.io/docs/latest/framework/data/entity-framework-core/mysql

        //var builder = new DbContextOptionsBuilder<MonoOnAbpDbContext>()
        //    .UseMySQL(configuration.GetConnectionString("Default"));

        // Switch to EF Core MySQL Provider: Volo.Abp.EntityFrameworkCore.MySQL.Pomelo/Microting
        var builder = new DbContextOptionsBuilder<MonoOnAbpDbContext>()
           .UseMySql(configuration.GetConnectionString("Default"), ServerVersion.AutoDetect(configuration.GetConnectionString("Default")));

        return new MonoOnAbpDbContext(builder.Options);
    }

    private static IConfigurationRoot BuildConfiguration()
    {
        var builder = new ConfigurationBuilder()
            .SetBasePath(Path.Combine(Directory.GetCurrentDirectory(), "../MonoOnAbp.DbMigrator/"))
            .AddJsonFile("appsettings.json", optional: false)
            .AddEnvironmentVariables();

        return builder.Build();
    }
}
