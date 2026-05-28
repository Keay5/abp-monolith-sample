using MonoOnAbp.Samples;
using Xunit;

namespace MonoOnAbp.EntityFrameworkCore.Domains;

[Collection(MonoOnAbpTestConsts.CollectionDefinitionName)]
public class EfCoreSampleDomainTests : SampleDomainTests<MonoOnAbpEntityFrameworkCoreTestModule>
{

}
