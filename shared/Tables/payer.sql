CREATE TABLE [shared].[payer] (
    [payerid]          UNIQUEIDENTIFIER CONSTRAINT [df_payer_payerid] DEFAULT (newid()) NOT NULL,
    [payercode]        VARCHAR (50)     NOT NULL,
    [payername]        NVARCHAR (200)   NOT NULL,
    [carriergroupid]   BIGINT           NULL,
    [isactive]         BIT              CONSTRAINT [df_payer_isactive] DEFAULT ((1)) NOT NULL,
    [timelyfilingdays] INT              NULL,
    [contactemail]     NVARCHAR (320)   NULL,
    [contactphone]     VARCHAR (50)     NULL,
    [contactaddress]   NVARCHAR (500)   NULL,
    [rowver]           ROWVERSION       NOT NULL,
    [createddateutc]   DATETIME2 (3)    NULL,
    [modifieddateutc]  DATETIME2 (3)    NULL,
    CONSTRAINT [pk_payer] PRIMARY KEY NONCLUSTERED ([payerid] ASC),
    CONSTRAINT [fk_payer_carriergroup] FOREIGN KEY ([carriergroupid]) REFERENCES [shared].[carriergroup] ([carriergroupid]),
    CONSTRAINT [uq_payer_payercode] UNIQUE NONCLUSTERED ([payercode] ASC)
);
GO

