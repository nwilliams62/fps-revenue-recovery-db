CREATE TABLE [temp].[contractrate] (
    [contractrateid]    BIGINT          NULL,
    [drugid]            BIGINT          NULL,
    [contractid]        INT             NULL,
    [rateperunit]       DECIMAL (19, 6) NULL,
    [ratetype]          NVARCHAR (MAX)  NULL,
    [ratesource]        NVARCHAR (MAX)  NULL,
    [awpsnapshotdate]   DATE            NULL,
    [effectivefromdate] DATE            NULL,
    [effectivetodate]   DATE            NULL,
    [isactive]          BIT             NULL,
    [ratecategory]      NVARCHAR (MAX)  NULL,
    [flexrateber]       BIT             NULL,
    [flexrateger]       BIT             NULL,
    [vaccine]           BIT             NULL,
    [plantype]          NVARCHAR (MAX)  NULL,
    [createddateutc]    DATETIME2 (7)   NULL,
    [modifieddateutc]   DATETIME2 (7)   NULL
);
GO

