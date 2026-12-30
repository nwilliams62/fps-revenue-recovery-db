CREATE TABLE [fps].[receiptapplication] (
    [receiptapplicationid]       BIGINT          IDENTITY (1, 1) NOT NULL,
    [receiptid]                  BIGINT          NOT NULL,
    [claimid]                    BIGINT          NOT NULL,
    [caseid]                     BIGINT          NOT NULL,
    [cashapplied]                DECIMAL (19, 4) NULL,
    [copayapplied]               DECIMAL (19, 4) NULL,
    [aramount]                   DECIMAL (19, 4) NULL,
    [ingredientcostadjustment90] DECIMAL (19, 4) NULL,
    [dispensingfeeadjustment91]  DECIMAL (19, 4) NULL,
    [copayadjustment3]           DECIMAL (19, 4) NULL,
    [poscharges130]              DECIMAL (19, 4) NULL,
    [otheradjustment]            DECIMAL (19, 4) NULL,
    [adjustmentcodes]            NVARCHAR (500)  NULL,
    [daystodeposit]              INT             NULL,
    [createddateutc]             DATETIME2 (3)   NULL,
    [rowver]                     ROWVERSION      NOT NULL
);
GO

ALTER TABLE [fps].[receiptapplication]
    ADD CONSTRAINT [pk_fv_receiptapplication] PRIMARY KEY CLUSTERED ([receiptapplicationid] ASC);
GO

ALTER TABLE [fps].[receiptapplication]
    ADD CONSTRAINT [fk_fv_receiptapplication_receipt] FOREIGN KEY ([receiptid]) REFERENCES [fps].[receipt] ([receiptid]);
GO

ALTER TABLE [fps].[receiptapplication]
    ADD CONSTRAINT [fk_fv_receiptapplication_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]);
GO

