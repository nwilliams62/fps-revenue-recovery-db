CREATE TABLE [tempshared].[carriergroup] (
    [carriergroupid]       BIGINT          NULL,
    [carriergroupcode]     NVARCHAR (MAX)  NULL,
    [carriergroupname]     NVARCHAR (MAX)  NULL,
    [isactive]             BIT             NULL,
    [revrec_created_date]  DATETIME2 (7)   NULL,
    [revrec_modified_date] DATETIME2 (7)   NULL,
    [revrec_created_by]    NVARCHAR (MAX)  NULL,
    [revrec_modified_by]   NVARCHAR (MAX)  NULL,
    [revrec_batch_id]      BIGINT          NULL,
    [revrec_source_id]     INT             NULL,
    [revrec_sha2_hash]     VARBINARY (MAX) NULL
);
GO

