using Xunit;

namespace MonoOnAbp.EntityFrameworkCore;

[CollectionDefinition(MonoOnAbpTestConsts.CollectionDefinitionName)]
public class MonoOnAbpEntityFrameworkCoreCollection : ICollectionFixture<MonoOnAbpEntityFrameworkCoreFixture>
{

}
