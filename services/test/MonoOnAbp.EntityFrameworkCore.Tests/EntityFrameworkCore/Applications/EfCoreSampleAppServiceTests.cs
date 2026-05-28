using MonoOnAbp.Samples;
using Xunit;

namespace MonoOnAbp.EntityFrameworkCore.Applications;

[Collection(MonoOnAbpTestConsts.CollectionDefinitionName)]
public class EfCoreSampleAppServiceTests : SampleAppServiceTests<MonoOnAbpEntityFrameworkCoreTestModule>
{

}
