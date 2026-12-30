CREATE TABLE [fps].[contractversion] (
    [contractversionid]  BIGINT          IDENTITY (1, 1) NOT NULL,
    [contractid]         BIGINT          NOT NULL,
    [versionnumber]      INT             NOT NULL,
    [effectivefromdate]  DATE            NOT NULL,
    [effectivetodate]    DATE            NULL,
    [pricingbasis]       VARCHAR (50)    NULL,
    [awpdiscountpercent] DECIMAL (12, 8) NULL,
    [dispensingfee]      DECIMAL (19, 4) NULL,
    [macapplies]         BIT             NULL,
    [rowver]             ROWVERSION      NOT NULL,
    [createddateutc]     DATETIME2 (3)   NULL,
    [modifieddateutc]    DATETIME2 (3)   NULL,
    CONSTRAINT [pk_contractversion] PRIMARY KEY CLUSTERED ([contractversionid] ASC),
    CONSTRAINT [fk_contractversion_contract] FOREIGN KEY ([contractid]) REFERENCES [fps].[contract] ([contractid]),
    CONSTRAINT [uq_contractversion_number] UNIQUE NONCLUSTERED ([contractid] ASC, [versionnumber] ASC)
);
GO

CREATE NONCLUSTERED INDEX [ix_contractversion_effective]
    ON [fps].[contractversion]([contractid] ASC, [effectivefromdate] ASC, [effectivetodate] ASC);
GO

