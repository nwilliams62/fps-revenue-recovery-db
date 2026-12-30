CREATE TABLE [temp].[contract] (
    [pbm]                NVARCHAR (MAX) NULL,
    [contractid]         INT            NULL,
    [network_name]       NVARCHAR (MAX) NULL,
    [contractstatus]     NVARCHAR (MAX) NULL,
    [effectivefromdate]  DATE           NULL,
    [effectivetodate]    DATE           NULL,
    [activatedbyuserid]  INT            NULL,
    [activatedatutc]     DATETIME       NULL,
    [contingencyfeerate] DECIMAL (9, 6) NULL,
    [payerid]            NVARCHAR (MAX) NULL,
    [networkid]          NVARCHAR (MAX) NULL,
    [binnumber]          NVARCHAR (MAX) NULL,
    [pcn]                NVARCHAR (MAX) NULL,
    [createddateutc]     DATETIME       NULL,
    [modifieddateutc]    DATETIME       NULL,
    [carriergroupid]     BIGINT         NULL,
    [carrierid]          BIGINT         NULL
);
GO

