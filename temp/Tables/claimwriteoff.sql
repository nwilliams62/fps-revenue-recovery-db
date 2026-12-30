CREATE TABLE [temp].[claimwriteoff] (
    [claimwriteoffid]      BIGINT          NULL,
    [claimid]              BIGINT          NULL,
    [sessionnumber]        NVARCHAR (MAX)  NULL,
    [transactiontype]      NVARCHAR (MAX)  NULL,
    [transactioncode]      NVARCHAR (MAX)  NULL,
    [glcode]               NVARCHAR (MAX)  NULL,
    [writeoffpolicy]       NVARCHAR (MAX)  NULL,
    [writeoffamount]       DECIMAL (19, 4) NULL,
    [writeoffdate]         DATE            NULL,
    [coordinatorname]      NVARCHAR (MAX)  NULL,
    [weekendingdate]       DATE            NULL,
    [tags]                 NVARCHAR (MAX)  NULL,
    [claimnotes]           NVARCHAR (MAX)  NULL,
    [createddateutc]       DATETIME2 (7)   NULL,
    [revrec_created_date]  DATETIME2 (7)   NULL,
    [revrec_modified_date] DATETIME2 (7)   NULL,
    [revrec_created_by]    NVARCHAR (MAX)  NULL,
    [revrec_modified_by]   NVARCHAR (MAX)  NULL,
    [revrec_batch_id]      BIGINT          NULL,
    [revrec_source_id]     INT             NULL,
    [revrec_sha2_hash]     VARBINARY (MAX) NULL
);
GO

