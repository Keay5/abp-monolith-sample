using MonoOnAbp.Localization;
using Volo.Abp.Authorization.Permissions;
using Volo.Abp.Localization;
using Volo.Abp.MultiTenancy;

namespace MonoOnAbp.Permissions;

public class MonoOnAbpPermissionDefinitionProvider : PermissionDefinitionProvider
{
    public override void Define(IPermissionDefinitionContext context)
    {
        var myGroup = context.AddGroup(MonoOnAbpPermissions.GroupName);

        var booksPermission = myGroup.AddPermission(MonoOnAbpPermissions.Books.Default, L("Permission:Books"));
        booksPermission.AddChild(MonoOnAbpPermissions.Books.Create, L("Permission:Books.Create"));
        booksPermission.AddChild(MonoOnAbpPermissions.Books.Edit, L("Permission:Books.Edit"));
        booksPermission.AddChild(MonoOnAbpPermissions.Books.Delete, L("Permission:Books.Delete"));
        //Define your own permissions here. Example:
        //myGroup.AddPermission(MonoOnAbpPermissions.MyPermission1, L("Permission:MyPermission1"));
    }

    private static LocalizableString L(string name)
    {
        return LocalizableString.Create<MonoOnAbpResource>(name);
    }
}
