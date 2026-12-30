CREATE TABLE [tempshared].[appuser] (
    [appuserid]       INT            NULL,
    [entraobjectid]   NVARCHAR (MAX) NULL,
    [displayname]     NVARCHAR (MAX) NULL,
    [emailaddress]    NVARCHAR (MAX) NULL,
    [isactive]        BIT            NULL,
    [createddateutc]  DATETIME2 (7)  NULL,
    [modifieddateutc] DATETIME2 (7)  NULL
);
GO

