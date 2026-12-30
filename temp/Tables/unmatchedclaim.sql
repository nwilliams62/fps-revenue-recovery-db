CREATE TABLE [temp].[unmatchedclaim] (
    [unmatchedclaimid]    BIGINT         NULL,
    [claimid]             BIGINT         NULL,
    [unmatchedreasoncode] NVARCHAR (MAX) NULL,
    [matchlevelattempted] NVARCHAR (MAX) NULL,
    [detectedatutc]       DATETIME2 (7)  NULL,
    [pipelinerunid]       NVARCHAR (MAX) NULL,
    [createddateutc]      DATETIME2 (7)  NULL,
    [modifieddateutc]     DATETIME2 (7)  NULL
);
GO

