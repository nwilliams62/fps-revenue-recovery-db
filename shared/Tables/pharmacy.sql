CREATE TABLE [shared].[pharmacy] (
    [pharmacyid]     BIGINT         IDENTITY (1, 1) NOT NULL,
    [providerid]     BIGINT         NOT NULL,
    [ncpdp]          VARCHAR (20)   NOT NULL,
    [pharmacyname]   NVARCHAR (200) NULL,
    [isactive]       BIT            NULL,
    [createddateutc] DATETIME2 (3)  NULL,
    CONSTRAINT [pk_pharmacy] PRIMARY KEY CLUSTERED ([pharmacyid] ASC),
    CONSTRAINT [fk_pharmacy_provider] FOREIGN KEY ([providerid]) REFERENCES [shared].[provider] ([providerid])
);
GO

CREATE NONCLUSTERED INDEX [ix_pharmacy_ncpdp]
    ON [shared].[pharmacy]([ncpdp] ASC);
GO

