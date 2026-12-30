CREATE TABLE [fps].[unmatchedclaim] (
    [unmatchedclaimid]    BIGINT        IDENTITY (1, 1) NOT NULL,
    [claimid]             BIGINT        NOT NULL,
    [unmatchedreasoncode] VARCHAR (50)  NOT NULL,
    [matchlevelattempted] VARCHAR (20)  NULL,
    [detectedatutc]       DATETIME2 (3) NOT NULL,
    [pipelinerunid]       VARCHAR (100) NULL,
    [createddateutc]      DATETIME2 (3) NULL,
    [modifieddateutc]     DATETIME2 (3) NULL
);
GO

ALTER TABLE [fps].[unmatchedclaim]
    ADD CONSTRAINT [pk_unmatchedclaim] PRIMARY KEY CLUSTERED ([unmatchedclaimid] ASC);
GO

ALTER TABLE [fps].[unmatchedclaim]
    ADD CONSTRAINT [uq_unmatchedclaim_claim] UNIQUE NONCLUSTERED ([claimid] ASC);
GO

CREATE NONCLUSTERED INDEX [ix_unmatchedclaim_reason_detected]
    ON [fps].[unmatchedclaim]([unmatchedreasoncode] ASC, [detectedatutc] ASC)
    INCLUDE([claimid], [matchlevelattempted]);
GO

ALTER TABLE [fps].[unmatchedclaim]
    ADD CONSTRAINT [fk_unmatchedclaim_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]);
GO

