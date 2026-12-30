CREATE TABLE [temp].[closurereason] (
    [closurereasonid]   INT            NULL,
    [reasoncode]        NVARCHAR (MAX) NULL,
    [reasontext]        NVARCHAR (MAX) NULL,
    [issystemprotected] BIT            NULL,
    [isactive]          BIT            NULL,
    [displayorder]      INT            NULL,
    [createddateutc]    DATETIME2 (7)  NULL,
    [modifieddateutc]   DATETIME2 (7)  NULL,
    [modifiedbyuserid]  INT            NULL
);
GO

