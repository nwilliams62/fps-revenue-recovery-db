CREATE TABLE [temp].[claim] (
    [claimid]              BIGINT          NULL,
    [prescriptionid]       BIGINT          NULL,
    [planid]               INT             NULL,
    [claimreferencenumber] NVARCHAR (MAX)  NULL,
    [filldate]             DATE            NULL,
    [transmitteddate]      DATE            NULL,
    [cob]                  SMALLINT        NULL,
    [refillnumber]         SMALLINT        NULL,
    [dawcode]              NVARCHAR (MAX)  NULL,
    [quantitydispensed]    DECIMAL (18, 4) NULL,
    [packsize]             DECIMAL (18, 4) NULL,
    [dayssupply]           SMALLINT        NULL,
    [claimstatus]          NVARCHAR (MAX)  NULL,
    [createddateutc]       DATETIME2 (7)   NULL,
    [modifieddateutc]      DATETIME2 (7)   NULL,
    [revrec_created_date]  DATETIME2 (7)   NULL,
    [revrec_modified_date] DATETIME2 (7)   NULL,
    [revrec_created_by]    NVARCHAR (MAX)  NULL,
    [revrec_modified_by]   NVARCHAR (MAX)  NULL,
    [revrec_batch_id]      BIGINT          NULL,
    [revrec_source_id]     INT             NULL,
    [revrec_sha2_hash]     VARBINARY (MAX) NULL
);
GO

