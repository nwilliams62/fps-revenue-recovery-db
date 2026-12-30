CREATE TABLE [fps].[contractrate] (
    [contractrateid]    BIGINT          IDENTITY (1, 1) NOT NULL,
    [drugid]            BIGINT          NOT NULL,
    [contractid]        BIGINT          NULL,
    [rateperunit]       DECIMAL (19, 6) NOT NULL,
    [ratetype]          VARCHAR (20)    CONSTRAINT [df_contractrate_ratetype] DEFAULT ('mac') NOT NULL,
    [ratesource]        VARCHAR (20)    CONSTRAINT [df_contractrate_ratesource] DEFAULT ('manual') NOT NULL,
    [awpsnapshotdate]   DATE            NULL,
    [effectivefromdate] DATE            NOT NULL,
    [effectivetodate]   DATE            NULL,
    [isactive]          BIT             CONSTRAINT [df_contractrate_isactive] DEFAULT ((1)) NOT NULL,
    [ratecategory]      VARCHAR (100)   NOT NULL,
    [flexrateber]       BIT             CONSTRAINT [df_contractrate_flexrateber] DEFAULT ((0)) NOT NULL,
    [flexrateger]       BIT             CONSTRAINT [df_contractrate_flexrateger] DEFAULT ((0)) NOT NULL,
    [vaccine]           BIT             CONSTRAINT [df_contractrate_vaccine] DEFAULT ((0)) NOT NULL,
    [plantype]          VARCHAR (100)   CONSTRAINT [df_contractrate_plantype] DEFAULT ('commercial') NULL,
    [rowver]            ROWVERSION      NOT NULL,
    [createddateutc]    DATETIME2 (3)   NULL,
    [modifieddateutc]   DATETIME2 (3)   NULL,
    CONSTRAINT [pk_contractrate] PRIMARY KEY CLUSTERED ([contractrateid] ASC),
    CONSTRAINT [ck_contractrate_awpsnapshot] CHECK ([ratesource]='awp' AND [awpsnapshotdate] IS NOT NULL OR [ratesource]='manual' AND [awpsnapshotdate] IS NULL),
    CONSTRAINT [ck_contractrate_ratecategory] CHECK ([ratecategory]='GENERIC90DAY' OR [ratecategory]='BRAND90DAY' OR [ratecategory]='GENERIC30DAY' OR [ratecategory]='BRAND30DAY'),
    CONSTRAINT [ck_contractrate_ratesource] CHECK ([ratesource]='awp' OR [ratesource]='manual'),
    CONSTRAINT [ck_contractrate_ratetype] CHECK ([ratetype]='flat' OR [ratetype]='awp_percent' OR [ratetype]='mac'),
    CONSTRAINT [fk_contractrate_contract] FOREIGN KEY ([contractid]) REFERENCES [fps].[contract] ([contractid]),
    CONSTRAINT [fk_contractrate_drug] FOREIGN KEY ([drugid]) REFERENCES [shared].[drug] ([drugid])
);
GO

CREATE NONCLUSTERED INDEX [ix_contractrate_drug_effective]
    ON [fps].[contractrate]([drugid] ASC, [effectivefromdate] ASC, [effectivetodate] ASC);
GO

