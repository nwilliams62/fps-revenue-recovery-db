CREATE TABLE [temp].[receiptapplication] (
    [receiptapplicationid]       BIGINT          NULL,
    [receiptid]                  BIGINT          NULL,
    [claimid]                    BIGINT          NULL,
    [cashapplied]                DECIMAL (19, 4) NULL,
    [copayapplied]               DECIMAL (19, 4) NULL,
    [aramount]                   DECIMAL (19, 4) NULL,
    [ingredientcostadjustment90] DECIMAL (19, 4) NULL,
    [dispensingfeeadjustment91]  DECIMAL (19, 4) NULL,
    [copayadjustment3]           DECIMAL (19, 4) NULL,
    [poscharges130]              DECIMAL (19, 4) NULL,
    [otheradjustment]            DECIMAL (19, 4) NULL,
    [adjustmentcodes]            NVARCHAR (MAX)  NULL,
    [daystodeposit]              INT             NULL,
    [createddateutc]             DATETIME        NULL,
    [revrec_created_date]        DATETIME        NULL,
    [revrec_modified_date]       DATETIME        NULL,
    [revrec_created_by]          NVARCHAR (MAX)  NULL,
    [revrec_modified_by]         NVARCHAR (MAX)  NULL,
    [revrec_batch_id]            BIGINT          NULL,
    [revrec_source_id]           INT             NULL,
    [revrec_sha2_hash]           VARBINARY (MAX) NULL
);
GO

