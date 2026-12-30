CREATE TABLE [temp].[patient] (
    [patientid]            BIGINT          NULL,
    [cardholderid]         NVARCHAR (MAX)  NULL,
    [patientname]          NVARCHAR (MAX)  NULL,
    [patientgroup]         NVARCHAR (MAX)  NULL,
    [dateofbirth]          DATE            NULL,
    [createddateutc]       DATETIME2 (7)   NULL,
    [modifieddateutc]      DATETIME2 (7)   NULL,
    [revrec_sha2_hash]     VARBINARY (MAX) NULL,
    [revrec_created_date]  DATETIME2 (7)   NULL,
    [revrec_modified_date] DATETIME2 (7)   NULL,
    [revrec_created_by]    NVARCHAR (MAX)  NULL,
    [revrec_modified_by]   NVARCHAR (MAX)  NULL,
    [revrec_batch_id]      BIGINT          NULL
);
GO

