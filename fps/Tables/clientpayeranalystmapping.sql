CREATE TABLE [fps].[clientpayeranalystmapping] (
    [mappingid]        INT           IDENTITY (1, 1) NOT NULL,
    [carrierid]        BIGINT        NOT NULL,
    [analystappuserid] INT           NOT NULL,
    [rowver]           ROWVERSION    NOT NULL,
    [createddateutc]   DATETIME2 (3) NULL,
    [modifieddateutc]  DATETIME2 (3) NULL
);
GO

ALTER TABLE [fps].[clientpayeranalystmapping]
    ADD CONSTRAINT [fk_clientpayeranalystmapping_analyst] FOREIGN KEY ([analystappuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [fps].[clientpayeranalystmapping]
    ADD CONSTRAINT [fk_clientpayeranalystmapping_carrier] FOREIGN KEY ([carrierid]) REFERENCES [shared].[carrier] ([carrierid]);
GO

ALTER TABLE [fps].[clientpayeranalystmapping]
    ADD CONSTRAINT [pk_clientpayeranalystmapping] PRIMARY KEY CLUSTERED ([mappingid] ASC);
GO

ALTER TABLE [fps].[clientpayeranalystmapping]
    ADD CONSTRAINT [uq_clientpayeranalystmapping_carrier] UNIQUE NONCLUSTERED ([carrierid] ASC);
GO

