CREATE TABLE [fps].[contract] (
    [contractid]         BIGINT           IDENTITY (1, 1) NOT NULL,
    [carrierid]          BIGINT           NULL,
    [contractname]       NVARCHAR (200)   NOT NULL,
    [contractstatus]     VARCHAR (50)     NOT NULL,
    [effectivefromdate]  DATE             NULL,
    [effectivetodate]    DATE             NULL,
    [activatedbyuserid]  INT              NULL,
    [activatedatutc]     DATETIME2 (3)    NULL,
    [contingencyfeerate] DECIMAL (9, 6)   NULL,
    [payerid]            UNIQUEIDENTIFIER NULL,
    [networkid]          VARCHAR (50)     NULL,
    [binnumber]          VARCHAR (20)     NULL,
    [pcn]                VARCHAR (50)     NULL,
    [carriergroupid]     BIGINT           NULL,
    [berger]             BIT              CONSTRAINT [df_contract_berger] DEFAULT ((0)) NOT NULL,
    [specbrand]          BIT              CONSTRAINT [df_contract_specbrand] DEFAULT ((0)) NOT NULL,
    [rowver]             ROWVERSION       NOT NULL,
    [createddateutc]     DATETIME2 (3)    NULL,
    [modifieddateutc]    DATETIME2 (3)    NULL,
    CONSTRAINT [pk_contract] PRIMARY KEY CLUSTERED ([contractid] ASC),
    CONSTRAINT [fk_contract_activatedby] FOREIGN KEY ([activatedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [fk_contract_carrier] FOREIGN KEY ([carrierid]) REFERENCES [shared].[carrier] ([carrierid]),
    CONSTRAINT [fk_contract_carriergroup] FOREIGN KEY ([carriergroupid]) REFERENCES [shared].[carriergroup] ([carriergroupid]),
    CONSTRAINT [fk_contract_payer] FOREIGN KEY ([payerid]) REFERENCES [shared].[payer] ([payerid])
);
GO

CREATE NONCLUSTERED INDEX [ix_contract_matching]
    ON [fps].[contract]([contractstatus] ASC, [networkid] ASC, [binnumber] ASC, [pcn] ASC, [carriergroupid] ASC)
    INCLUDE([payerid], [effectivefromdate], [effectivetodate]);
GO

CREATE NONCLUSTERED INDEX [ix_contract_status]
    ON [fps].[contract]([contractstatus] ASC, [effectivefromdate] ASC, [effectivetodate] ASC);
GO

