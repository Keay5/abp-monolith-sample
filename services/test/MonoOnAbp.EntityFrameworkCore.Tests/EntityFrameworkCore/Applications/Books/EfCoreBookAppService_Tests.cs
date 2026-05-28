using MonoOnAbp.Books;
using Xunit;

namespace MonoOnAbp.EntityFrameworkCore.Applications.Books;

[Collection(MonoOnAbpTestConsts.CollectionDefinitionName)]
public class EfCoreBookAppService_Tests : BookAppService_Tests<MonoOnAbpEntityFrameworkCoreTestModule>
{

}