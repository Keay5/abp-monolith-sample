CREATE TABLE IF NOT EXISTS `__EFMigrationsHistory` (
    `MigrationId` varchar(150) CHARACTER SET utf8mb4 NOT NULL,
    `ProductVersion` varchar(32) CHARACTER SET utf8mb4 NOT NULL,
    CONSTRAINT `PK___EFMigrationsHistory` PRIMARY KEY (`MigrationId`)
) CHARACTER SET=utf8mb4;

START TRANSACTION;
DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    ALTER DATABASE CHARACTER SET utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpAuditLogExcelFiles` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `FileName` varchar(256) CHARACTER SET utf8mb4 NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        CONSTRAINT `PK_AbpAuditLogExcelFiles` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpAuditLogs` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `ApplicationName` varchar(96) CHARACTER SET utf8mb4 NULL,
        `UserId` char(36) COLLATE ascii_general_ci NULL,
        `UserName` varchar(256) CHARACTER SET utf8mb4 NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `TenantName` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ImpersonatorUserId` char(36) COLLATE ascii_general_ci NULL,
        `ImpersonatorUserName` varchar(256) CHARACTER SET utf8mb4 NULL,
        `ImpersonatorTenantId` char(36) COLLATE ascii_general_ci NULL,
        `ImpersonatorTenantName` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ExecutionTime` datetime(6) NOT NULL,
        `ExecutionDuration` int NOT NULL,
        `ClientIpAddress` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ClientName` varchar(128) CHARACTER SET utf8mb4 NULL,
        `ClientId` varchar(64) CHARACTER SET utf8mb4 NULL,
        `CorrelationId` varchar(64) CHARACTER SET utf8mb4 NULL,
        `BrowserInfo` varchar(512) CHARACTER SET utf8mb4 NULL,
        `HttpMethod` varchar(16) CHARACTER SET utf8mb4 NULL,
        `Url` varchar(256) CHARACTER SET utf8mb4 NULL,
        `Exceptions` longtext CHARACTER SET utf8mb4 NULL,
        `Comments` varchar(256) CHARACTER SET utf8mb4 NULL,
        `HttpStatusCode` int NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpAuditLogs` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpBackgroundJobs` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `ApplicationName` varchar(96) CHARACTER SET utf8mb4 NULL,
        `JobName` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `JobArgs` longtext CHARACTER SET utf8mb4 NOT NULL,
        `TryCount` smallint NOT NULL DEFAULT 0,
        `CreationTime` datetime(6) NOT NULL,
        `NextTryTime` datetime(6) NOT NULL,
        `LastTryTime` datetime(6) NULL,
        `IsAbandoned` tinyint(1) NOT NULL DEFAULT FALSE,
        `Priority` tinyint unsigned NOT NULL DEFAULT 15,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpBackgroundJobs` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpBlobContainers` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpBlobContainers` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpClaimTypes` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `Required` tinyint(1) NOT NULL,
        `IsStatic` tinyint(1) NOT NULL,
        `Regex` varchar(512) CHARACTER SET utf8mb4 NULL,
        `RegexDescription` varchar(128) CHARACTER SET utf8mb4 NULL,
        `Description` varchar(256) CHARACTER SET utf8mb4 NULL,
        `ValueType` int NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpClaimTypes` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpFeatureGroups` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `DisplayName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpFeatureGroups` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpFeatures` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `GroupName` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `ParentName` varchar(128) CHARACTER SET utf8mb4 NULL,
        `DisplayName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `Description` varchar(256) CHARACTER SET utf8mb4 NULL,
        `DefaultValue` varchar(256) CHARACTER SET utf8mb4 NULL,
        `IsVisibleToClients` tinyint(1) NOT NULL,
        `IsAvailableToHost` tinyint(1) NOT NULL,
        `AllowedProviders` varchar(256) CHARACTER SET utf8mb4 NULL,
        `ValueType` varchar(2048) CHARACTER SET utf8mb4 NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpFeatures` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpFeatureValues` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `Value` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderName` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ProviderKey` varchar(64) CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpFeatureValues` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpLinkUsers` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `SourceUserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `SourceTenantId` char(36) COLLATE ascii_general_ci NULL,
        `TargetUserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TargetTenantId` char(36) COLLATE ascii_general_ci NULL,
        CONSTRAINT `PK_AbpLinkUsers` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpOrganizationUnits` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `ParentId` char(36) COLLATE ascii_general_ci NULL,
        `Code` varchar(95) CHARACTER SET utf8mb4 NOT NULL,
        `DisplayName` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `EntityVersion` int NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        `LastModificationTime` datetime(6) NULL,
        `LastModifierId` char(36) COLLATE ascii_general_ci NULL,
        `IsDeleted` tinyint(1) NOT NULL DEFAULT FALSE,
        `DeleterId` char(36) COLLATE ascii_general_ci NULL,
        `DeletionTime` datetime(6) NULL,
        CONSTRAINT `PK_AbpOrganizationUnits` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpOrganizationUnits_AbpOrganizationUnits_ParentId` FOREIGN KEY (`ParentId`) REFERENCES `AbpOrganizationUnits` (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpPermissionGrants` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderName` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderKey` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpPermissionGrants` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpPermissionGroups` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `DisplayName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpPermissionGroups` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpPermissions` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `GroupName` varchar(128) CHARACTER SET utf8mb4 NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `ResourceName` varchar(256) CHARACTER SET utf8mb4 NULL,
        `ManagementPermissionName` varchar(128) CHARACTER SET utf8mb4 NULL,
        `ParentName` varchar(128) CHARACTER SET utf8mb4 NULL,
        `DisplayName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `IsEnabled` tinyint(1) NOT NULL,
        `MultiTenancySide` tinyint unsigned NOT NULL,
        `Providers` varchar(128) CHARACTER SET utf8mb4 NULL,
        `StateCheckers` varchar(256) CHARACTER SET utf8mb4 NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpPermissions` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpResourcePermissionGrants` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderName` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderKey` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `ResourceName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `ResourceKey` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpResourcePermissionGrants` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpRoles` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `Name` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `NormalizedName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `IsDefault` tinyint(1) NOT NULL,
        `IsStatic` tinyint(1) NOT NULL,
        `IsPublic` tinyint(1) NOT NULL,
        `EntityVersion` int NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpRoles` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpSecurityLogs` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `ApplicationName` varchar(96) CHARACTER SET utf8mb4 NULL,
        `Identity` varchar(96) CHARACTER SET utf8mb4 NULL,
        `Action` varchar(96) CHARACTER SET utf8mb4 NULL,
        `UserId` char(36) COLLATE ascii_general_ci NULL,
        `UserName` varchar(256) CHARACTER SET utf8mb4 NULL,
        `TenantName` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ClientId` varchar(64) CHARACTER SET utf8mb4 NULL,
        `CorrelationId` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ClientIpAddress` varchar(64) CHARACTER SET utf8mb4 NULL,
        `BrowserInfo` varchar(512) CHARACTER SET utf8mb4 NULL,
        `CreationTime` datetime(6) NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpSecurityLogs` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpSessions` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `SessionId` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `Device` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `DeviceInfo` varchar(256) CHARACTER SET utf8mb4 NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `ClientId` varchar(64) CHARACTER SET utf8mb4 NULL,
        `IpAddresses` varchar(2048) CHARACTER SET utf8mb4 NULL,
        `SignedIn` datetime(6) NOT NULL,
        `LastAccessed` datetime(6) NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpSessions` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpSettingDefinitions` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `DisplayName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `Description` varchar(512) CHARACTER SET utf8mb4 NULL,
        `DefaultValue` varchar(2048) CHARACTER SET utf8mb4 NULL,
        `IsVisibleToClients` tinyint(1) NOT NULL,
        `Providers` varchar(1024) CHARACTER SET utf8mb4 NULL,
        `IsInherited` tinyint(1) NOT NULL,
        `IsEncrypted` tinyint(1) NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpSettingDefinitions` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpSettings` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `Value` varchar(2048) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderName` varchar(64) CHARACTER SET utf8mb4 NULL,
        `ProviderKey` varchar(64) CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpSettings` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpTenants` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `NormalizedName` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `EntityVersion` int NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        `LastModificationTime` datetime(6) NULL,
        `LastModifierId` char(36) COLLATE ascii_general_ci NULL,
        `IsDeleted` tinyint(1) NOT NULL DEFAULT FALSE,
        `DeleterId` char(36) COLLATE ascii_general_ci NULL,
        `DeletionTime` datetime(6) NULL,
        CONSTRAINT `PK_AbpTenants` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserDelegations` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `SourceUserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TargetUserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `StartTime` datetime(6) NOT NULL,
        `EndTime` datetime(6) NOT NULL,
        CONSTRAINT `PK_AbpUserDelegations` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUsers` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `UserName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `NormalizedUserName` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `Name` varchar(64) CHARACTER SET utf8mb4 NULL,
        `Surname` varchar(64) CHARACTER SET utf8mb4 NULL,
        `Email` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `NormalizedEmail` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `EmailConfirmed` tinyint(1) NOT NULL DEFAULT FALSE,
        `PasswordHash` varchar(256) CHARACTER SET utf8mb4 NULL,
        `SecurityStamp` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `IsExternal` tinyint(1) NOT NULL DEFAULT FALSE,
        `PhoneNumber` varchar(16) CHARACTER SET utf8mb4 NULL,
        `PhoneNumberConfirmed` tinyint(1) NOT NULL DEFAULT FALSE,
        `IsActive` tinyint(1) NOT NULL,
        `TwoFactorEnabled` tinyint(1) NOT NULL DEFAULT FALSE,
        `LockoutEnd` datetime(6) NULL,
        `LockoutEnabled` tinyint(1) NOT NULL DEFAULT FALSE,
        `AccessFailedCount` int NOT NULL DEFAULT 0,
        `ShouldChangePasswordOnNextLogin` tinyint(1) NOT NULL,
        `EntityVersion` int NOT NULL,
        `LastPasswordChangeTime` datetime(6) NULL,
        `LastSignInTime` datetime(6) NULL,
        `Leaved` tinyint(1) NOT NULL DEFAULT FALSE,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        `LastModificationTime` datetime(6) NULL,
        `LastModifierId` char(36) COLLATE ascii_general_ci NULL,
        `IsDeleted` tinyint(1) NOT NULL DEFAULT FALSE,
        `DeleterId` char(36) COLLATE ascii_general_ci NULL,
        `DeletionTime` datetime(6) NULL,
        CONSTRAINT `PK_AbpUsers` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AppBooks` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `Type` int NOT NULL,
        `PublishDate` datetime(6) NOT NULL,
        `Price` float NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        `LastModificationTime` datetime(6) NULL,
        `LastModifierId` char(36) COLLATE ascii_general_ci NULL,
        CONSTRAINT `PK_AppBooks` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `OpenIddictApplications` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `ApplicationType` varchar(50) CHARACTER SET utf8mb4 NULL,
        `ClientId` varchar(100) CHARACTER SET utf8mb4 NULL,
        `ClientSecret` longtext CHARACTER SET utf8mb4 NULL,
        `ClientType` varchar(50) CHARACTER SET utf8mb4 NULL,
        `ConsentType` varchar(50) CHARACTER SET utf8mb4 NULL,
        `DisplayName` longtext CHARACTER SET utf8mb4 NULL,
        `DisplayNames` longtext CHARACTER SET utf8mb4 NULL,
        `JsonWebKeySet` longtext CHARACTER SET utf8mb4 NULL,
        `Permissions` longtext CHARACTER SET utf8mb4 NULL,
        `PostLogoutRedirectUris` longtext CHARACTER SET utf8mb4 NULL,
        `Properties` longtext CHARACTER SET utf8mb4 NULL,
        `RedirectUris` longtext CHARACTER SET utf8mb4 NULL,
        `Requirements` longtext CHARACTER SET utf8mb4 NULL,
        `Settings` longtext CHARACTER SET utf8mb4 NULL,
        `FrontChannelLogoutUri` longtext CHARACTER SET utf8mb4 NULL,
        `ClientUri` longtext CHARACTER SET utf8mb4 NULL,
        `LogoUri` longtext CHARACTER SET utf8mb4 NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        `LastModificationTime` datetime(6) NULL,
        `LastModifierId` char(36) COLLATE ascii_general_ci NULL,
        `IsDeleted` tinyint(1) NOT NULL DEFAULT FALSE,
        `DeleterId` char(36) COLLATE ascii_general_ci NULL,
        `DeletionTime` datetime(6) NULL,
        CONSTRAINT `PK_OpenIddictApplications` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `OpenIddictScopes` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `Description` longtext CHARACTER SET utf8mb4 NULL,
        `Descriptions` longtext CHARACTER SET utf8mb4 NULL,
        `DisplayName` longtext CHARACTER SET utf8mb4 NULL,
        `DisplayNames` longtext CHARACTER SET utf8mb4 NULL,
        `Name` varchar(200) CHARACTER SET utf8mb4 NULL,
        `Properties` longtext CHARACTER SET utf8mb4 NULL,
        `Resources` longtext CHARACTER SET utf8mb4 NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        `LastModificationTime` datetime(6) NULL,
        `LastModifierId` char(36) COLLATE ascii_general_ci NULL,
        `IsDeleted` tinyint(1) NOT NULL DEFAULT FALSE,
        `DeleterId` char(36) COLLATE ascii_general_ci NULL,
        `DeletionTime` datetime(6) NULL,
        CONSTRAINT `PK_OpenIddictScopes` PRIMARY KEY (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpAuditLogActions` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `AuditLogId` char(36) COLLATE ascii_general_ci NOT NULL,
        `ServiceName` varchar(256) CHARACTER SET utf8mb4 NULL,
        `MethodName` varchar(128) CHARACTER SET utf8mb4 NULL,
        `Parameters` varchar(2000) CHARACTER SET utf8mb4 NULL,
        `ExecutionTime` datetime(6) NOT NULL,
        `ExecutionDuration` int NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpAuditLogActions` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpAuditLogActions_AbpAuditLogs_AuditLogId` FOREIGN KEY (`AuditLogId`) REFERENCES `AbpAuditLogs` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpEntityChanges` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `AuditLogId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `ChangeTime` datetime(6) NOT NULL,
        `ChangeType` tinyint unsigned NOT NULL,
        `EntityTenantId` char(36) COLLATE ascii_general_ci NULL,
        `EntityId` varchar(128) CHARACTER SET utf8mb4 NULL,
        `EntityTypeFullName` varchar(512) CHARACTER SET utf8mb4 NOT NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpEntityChanges` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpEntityChanges_AbpAuditLogs_AuditLogId` FOREIGN KEY (`AuditLogId`) REFERENCES `AbpAuditLogs` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpBlobs` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `ContainerId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `Name` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `Content` longblob NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpBlobs` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpBlobs_AbpBlobContainers_ContainerId` FOREIGN KEY (`ContainerId`) REFERENCES `AbpBlobContainers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpOrganizationUnitRoles` (
        `RoleId` char(36) COLLATE ascii_general_ci NOT NULL,
        `OrganizationUnitId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        CONSTRAINT `PK_AbpOrganizationUnitRoles` PRIMARY KEY (`OrganizationUnitId`, `RoleId`),
        CONSTRAINT `FK_AbpOrganizationUnitRoles_AbpOrganizationUnits_OrganizationUn~` FOREIGN KEY (`OrganizationUnitId`) REFERENCES `AbpOrganizationUnits` (`Id`) ON DELETE CASCADE,
        CONSTRAINT `FK_AbpOrganizationUnitRoles_AbpRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `AbpRoles` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpRoleClaims` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `RoleId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `ClaimType` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `ClaimValue` varchar(1024) CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpRoleClaims` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpRoleClaims_AbpRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `AbpRoles` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpTenantConnectionStrings` (
        `TenantId` char(36) COLLATE ascii_general_ci NOT NULL,
        `Name` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `Value` varchar(1024) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpTenantConnectionStrings` PRIMARY KEY (`TenantId`, `Name`),
        CONSTRAINT `FK_AbpTenantConnectionStrings_AbpTenants_TenantId` FOREIGN KEY (`TenantId`) REFERENCES `AbpTenants` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserClaims` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `ClaimType` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `ClaimValue` varchar(1024) CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpUserClaims` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpUserClaims_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserLogins` (
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `LoginProvider` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `ProviderKey` varchar(196) CHARACTER SET utf8mb4 NOT NULL,
        `ProviderDisplayName` varchar(128) CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpUserLogins` PRIMARY KEY (`UserId`, `LoginProvider`),
        CONSTRAINT `FK_AbpUserLogins_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserOrganizationUnits` (
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `OrganizationUnitId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `CreationTime` datetime(6) NOT NULL,
        `CreatorId` char(36) COLLATE ascii_general_ci NULL,
        CONSTRAINT `PK_AbpUserOrganizationUnits` PRIMARY KEY (`OrganizationUnitId`, `UserId`),
        CONSTRAINT `FK_AbpUserOrganizationUnits_AbpOrganizationUnits_OrganizationUn~` FOREIGN KEY (`OrganizationUnitId`) REFERENCES `AbpOrganizationUnits` (`Id`) ON DELETE CASCADE,
        CONSTRAINT `FK_AbpUserOrganizationUnits_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserPasskeys` (
        `CredentialId` varbinary(1024) NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `Data` json NULL,
        CONSTRAINT `PK_AbpUserPasskeys` PRIMARY KEY (`CredentialId`),
        CONSTRAINT `FK_AbpUserPasskeys_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserPasswordHistories` (
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `Password` varchar(256) CHARACTER SET utf8mb4 NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `CreatedAt` datetime(6) NOT NULL,
        CONSTRAINT `PK_AbpUserPasswordHistories` PRIMARY KEY (`UserId`, `Password`),
        CONSTRAINT `FK_AbpUserPasswordHistories_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserRoles` (
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `RoleId` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        CONSTRAINT `PK_AbpUserRoles` PRIMARY KEY (`UserId`, `RoleId`),
        CONSTRAINT `FK_AbpUserRoles_AbpRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `AbpRoles` (`Id`) ON DELETE CASCADE,
        CONSTRAINT `FK_AbpUserRoles_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpUserTokens` (
        `UserId` char(36) COLLATE ascii_general_ci NOT NULL,
        `LoginProvider` varchar(64) CHARACTER SET utf8mb4 NOT NULL,
        `Name` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `Value` longtext CHARACTER SET utf8mb4 NULL,
        CONSTRAINT `PK_AbpUserTokens` PRIMARY KEY (`UserId`, `LoginProvider`, `Name`),
        CONSTRAINT `FK_AbpUserTokens_AbpUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `AbpUsers` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `OpenIddictAuthorizations` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `ApplicationId` char(36) COLLATE ascii_general_ci NULL,
        `CreationDate` datetime(6) NULL,
        `Properties` longtext CHARACTER SET utf8mb4 NULL,
        `Scopes` longtext CHARACTER SET utf8mb4 NULL,
        `Status` varchar(50) CHARACTER SET utf8mb4 NULL,
        `Subject` varchar(400) CHARACTER SET utf8mb4 NULL,
        `Type` varchar(50) CHARACTER SET utf8mb4 NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_OpenIddictAuthorizations` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_OpenIddictAuthorizations_OpenIddictApplications_ApplicationId` FOREIGN KEY (`ApplicationId`) REFERENCES `OpenIddictApplications` (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `AbpEntityPropertyChanges` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `TenantId` char(36) COLLATE ascii_general_ci NULL,
        `EntityChangeId` char(36) COLLATE ascii_general_ci NOT NULL,
        `NewValue` varchar(512) CHARACTER SET utf8mb4 NULL,
        `OriginalValue` varchar(512) CHARACTER SET utf8mb4 NULL,
        `PropertyName` varchar(128) CHARACTER SET utf8mb4 NOT NULL,
        `PropertyTypeFullName` varchar(512) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_AbpEntityPropertyChanges` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_AbpEntityPropertyChanges_AbpEntityChanges_EntityChangeId` FOREIGN KEY (`EntityChangeId`) REFERENCES `AbpEntityChanges` (`Id`) ON DELETE CASCADE
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE TABLE `OpenIddictTokens` (
        `Id` char(36) COLLATE ascii_general_ci NOT NULL,
        `ApplicationId` char(36) COLLATE ascii_general_ci NULL,
        `AuthorizationId` char(36) COLLATE ascii_general_ci NULL,
        `CreationDate` datetime(6) NULL,
        `ExpirationDate` datetime(6) NULL,
        `Payload` longtext CHARACTER SET utf8mb4 NULL,
        `Properties` longtext CHARACTER SET utf8mb4 NULL,
        `RedemptionDate` datetime(6) NULL,
        `ReferenceId` varchar(100) CHARACTER SET utf8mb4 NULL,
        `Status` varchar(50) CHARACTER SET utf8mb4 NULL,
        `Subject` varchar(400) CHARACTER SET utf8mb4 NULL,
        `Type` varchar(150) CHARACTER SET utf8mb4 NULL,
        `ExtraProperties` longtext CHARACTER SET utf8mb4 NOT NULL,
        `ConcurrencyStamp` varchar(40) CHARACTER SET utf8mb4 NOT NULL,
        CONSTRAINT `PK_OpenIddictTokens` PRIMARY KEY (`Id`),
        CONSTRAINT `FK_OpenIddictTokens_OpenIddictApplications_ApplicationId` FOREIGN KEY (`ApplicationId`) REFERENCES `OpenIddictApplications` (`Id`),
        CONSTRAINT `FK_OpenIddictTokens_OpenIddictAuthorizations_AuthorizationId` FOREIGN KEY (`AuthorizationId`) REFERENCES `OpenIddictAuthorizations` (`Id`)
    ) CHARACTER SET=utf8mb4;

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpAuditLogActions_AuditLogId` ON `AbpAuditLogActions` (`AuditLogId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpAuditLogActions_TenantId_ServiceName_MethodName_Execution~` ON `AbpAuditLogActions` (`TenantId`, `ServiceName`, `MethodName`, `ExecutionTime`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpAuditLogs_TenantId_ExecutionTime` ON `AbpAuditLogs` (`TenantId`, `ExecutionTime`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpAuditLogs_TenantId_UserId_ExecutionTime` ON `AbpAuditLogs` (`TenantId`, `UserId`, `ExecutionTime`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpBackgroundJobs_IsAbandoned_NextTryTime` ON `AbpBackgroundJobs` (`IsAbandoned`, `NextTryTime`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpBlobContainers_TenantId_Name` ON `AbpBlobContainers` (`TenantId`, `Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpBlobs_ContainerId` ON `AbpBlobs` (`ContainerId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpBlobs_TenantId_ContainerId_Name` ON `AbpBlobs` (`TenantId`, `ContainerId`, `Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpEntityChanges_AuditLogId` ON `AbpEntityChanges` (`AuditLogId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpEntityChanges_TenantId_EntityTypeFullName_EntityId` ON `AbpEntityChanges` (`TenantId`, `EntityTypeFullName`, `EntityId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpEntityPropertyChanges_EntityChangeId` ON `AbpEntityPropertyChanges` (`EntityChangeId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpFeatureGroups_Name` ON `AbpFeatureGroups` (`Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpFeatures_GroupName` ON `AbpFeatures` (`GroupName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpFeatures_Name` ON `AbpFeatures` (`Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpFeatureValues_Name_ProviderName_ProviderKey` ON `AbpFeatureValues` (`Name`, `ProviderName`, `ProviderKey`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpLinkUsers_SourceUserId_SourceTenantId_TargetUserId_Target~` ON `AbpLinkUsers` (`SourceUserId`, `SourceTenantId`, `TargetUserId`, `TargetTenantId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpOrganizationUnitRoles_RoleId_OrganizationUnitId` ON `AbpOrganizationUnitRoles` (`RoleId`, `OrganizationUnitId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpOrganizationUnits_Code` ON `AbpOrganizationUnits` (`Code`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpOrganizationUnits_ParentId` ON `AbpOrganizationUnits` (`ParentId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpPermissionGrants_TenantId_Name_ProviderName_ProviderKey` ON `AbpPermissionGrants` (`TenantId`, `Name`, `ProviderName`, `ProviderKey`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpPermissionGroups_Name` ON `AbpPermissionGroups` (`Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpPermissions_GroupName` ON `AbpPermissions` (`GroupName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpPermissions_ResourceName_Name` ON `AbpPermissions` (`ResourceName`, `Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpResourcePermissionGrants_TenantId_Name_ResourceName_Resou~` ON `AbpResourcePermissionGrants` (`TenantId`, `Name`, `ResourceName`, `ResourceKey`, `ProviderName`, `ProviderKey`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpRoleClaims_RoleId` ON `AbpRoleClaims` (`RoleId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpRoles_NormalizedName` ON `AbpRoles` (`NormalizedName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSecurityLogs_TenantId_Action` ON `AbpSecurityLogs` (`TenantId`, `Action`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSecurityLogs_TenantId_ApplicationName` ON `AbpSecurityLogs` (`TenantId`, `ApplicationName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSecurityLogs_TenantId_Identity` ON `AbpSecurityLogs` (`TenantId`, `Identity`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSecurityLogs_TenantId_UserId` ON `AbpSecurityLogs` (`TenantId`, `UserId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSessions_Device` ON `AbpSessions` (`Device`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSessions_SessionId` ON `AbpSessions` (`SessionId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpSessions_TenantId_UserId` ON `AbpSessions` (`TenantId`, `UserId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpSettingDefinitions_Name` ON `AbpSettingDefinitions` (`Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE UNIQUE INDEX `IX_AbpSettings_Name_ProviderName_ProviderKey` ON `AbpSettings` (`Name`, `ProviderName`, `ProviderKey`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpTenants_Name` ON `AbpTenants` (`Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpTenants_NormalizedName` ON `AbpTenants` (`NormalizedName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUserClaims_UserId` ON `AbpUserClaims` (`UserId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUserLogins_LoginProvider_ProviderKey` ON `AbpUserLogins` (`LoginProvider`, `ProviderKey`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUserOrganizationUnits_UserId_OrganizationUnitId` ON `AbpUserOrganizationUnits` (`UserId`, `OrganizationUnitId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUserPasskeys_UserId` ON `AbpUserPasskeys` (`UserId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUserRoles_RoleId_UserId` ON `AbpUserRoles` (`RoleId`, `UserId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUsers_Email` ON `AbpUsers` (`Email`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUsers_NormalizedEmail` ON `AbpUsers` (`NormalizedEmail`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUsers_NormalizedUserName` ON `AbpUsers` (`NormalizedUserName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_AbpUsers_UserName` ON `AbpUsers` (`UserName`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_OpenIddictApplications_ClientId` ON `OpenIddictApplications` (`ClientId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_OpenIddictAuthorizations_ApplicationId_Status_Subject_Type` ON `OpenIddictAuthorizations` (`ApplicationId`, `Status`, `Subject`, `Type`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_OpenIddictScopes_Name` ON `OpenIddictScopes` (`Name`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_OpenIddictTokens_ApplicationId_Status_Subject_Type` ON `OpenIddictTokens` (`ApplicationId`, `Status`, `Subject`, `Type`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_OpenIddictTokens_AuthorizationId` ON `OpenIddictTokens` (`AuthorizationId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    CREATE INDEX `IX_OpenIddictTokens_ReferenceId` ON `OpenIddictTokens` (`ReferenceId`);

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

DROP PROCEDURE IF EXISTS MigrationsScript;
DELIMITER //
CREATE PROCEDURE MigrationsScript()
BEGIN
    IF NOT EXISTS(SELECT 1 FROM `__EFMigrationsHistory` WHERE `MigrationId` = '20260528112011_Initial') THEN

    INSERT INTO `__EFMigrationsHistory` (`MigrationId`, `ProductVersion`)
    VALUES ('20260528112011_Initial', '10.0.7');

    END IF;
END //
DELIMITER ;
CALL MigrationsScript();
DROP PROCEDURE MigrationsScript;

COMMIT;

