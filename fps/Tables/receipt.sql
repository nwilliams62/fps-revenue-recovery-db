CREATE TABLE [fps].[receipt] (
    [receiptid]                   BIGINT          IDENTITY (1, 1) NOT NULL,
    [carrierid]                   BIGINT          NULL,
    [planid]                      BIGINT          NULL,
    [checknumber]                 VARCHAR (50)    NOT NULL,
    [receipttype]                 VARCHAR (50)    NULL,
    [depositdate]                 DATE            NULL,
    [depositamount]               DECIMAL (19, 4) NULL,
    [receiptreferencenumber]      VARCHAR (50)    NULL,
    [createddateutc]              DATETIME2 (3)   NULL,
    [readyforclientbilling]       BIT             CONSTRAINT [df_receipt_readyforclientbilling] DEFAULT ((0)) NOT NULL,
    [readyforclientbillingatutc]  DATETIME2 (3)   NULL,
    [readyforclientbillinguserid] INT             NULL,
    [umdflag]                     BIT             NULL,
    [rowver]                      ROWVERSION      NOT NULL,
    CONSTRAINT [pk_fv_receipt] PRIMARY KEY CLUSTERED ([receiptid] ASC),
    CONSTRAINT [fk_fv_receipt_carrier] FOREIGN KEY ([carrierid]) REFERENCES [shared].[carrier] ([carrierid]),
    CONSTRAINT [fk_fv_receipt_plan] FOREIGN KEY ([planid]) REFERENCES [fps].[payerplan] ([planid]),
    CONSTRAINT [fk_receipt_billingreadyby] FOREIGN KEY ([readyforclientbillinguserid]) REFERENCES [shared].[appuser] ([appuserid])
);
GO

