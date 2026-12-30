CREATE TABLE [temp].[receipt] (
    [receiptid]                   BIGINT          NULL,
    [carrierid]                   BIGINT          NULL,
    [planid]                      INT             NULL,
    [checknumber]                 NVARCHAR (MAX)  NULL,
    [receipttype]                 NVARCHAR (MAX)  NULL,
    [depositdate]                 DATE            NULL,
    [receiptreferencenumber]      NVARCHAR (MAX)  NULL,
    [createddateutc]              DATETIME        NULL,
    [readyforclientbilling]       BIT             NULL,
    [readyforclientbillingatutc]  DATETIME        NULL,
    [readyforclientbillinguserid] INT             NULL,
    [revrec_created_date]         DATETIME        NULL,
    [revrec_modified_date]        DATETIME        NULL,
    [revrec_created_by]           NVARCHAR (MAX)  NULL,
    [revrec_modified_by]          NVARCHAR (MAX)  NULL,
    [revrec_batch_id]             BIGINT          NULL,
    [revrec_source_id]            INT             NULL,
    [revrec_sha2_hash]            VARBINARY (MAX) NULL
);
GO

