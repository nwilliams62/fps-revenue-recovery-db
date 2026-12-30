CREATE TABLE [tempshared].[temp_drug] (
    [drugid]               BIGINT          NULL,
    [ndc]                  NVARCHAR (MAX)  NULL,
    [drugdescription]      NVARCHAR (MAX)  NULL,
    [brandgeneric]         NVARCHAR (MAX)  NULL,
    [awpperunit]           DECIMAL (18, 4) NULL,
    [wacperunit]           DECIMAL (18, 4) NULL,
    [awppercent]           DECIMAL (18, 4) NULL,
    [percentoffawp]        DECIMAL (18, 4) NULL,
    [lastawpupdate]        DATE            NULL,
    [isactive]             BIT             NULL,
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

