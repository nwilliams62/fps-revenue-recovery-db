CREATE TABLE [temp].[contractversion] (
    [contractversionid]  INT             NULL,
    [contractid]         INT             NULL,
    [versionnumber]      INT             NULL,
    [effectivefromdate]  DATE            NULL,
    [effectivetodate]    DATE            NULL,
    [pricingbasis]       NVARCHAR (MAX)  NULL,
    [awpdiscountpercent] DECIMAL (12, 8) NULL,
    [dispensingfee]      DECIMAL (19, 4) NULL,
    [macapplies]         BIT             NULL,
    [createddateutc]     DATETIME2 (7)   NULL,
    [modifieddateutc]    DATETIME2 (7)   NULL
);
GO

