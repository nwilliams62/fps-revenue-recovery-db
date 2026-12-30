CREATE TABLE [fps].[unmatchedclaimresolution] (
    [unmatchedclaimresolutionid] BIGINT          IDENTITY (1, 1) NOT NULL,
    [claimid]                    BIGINT          NOT NULL,
    [unmatchedclaimid]           BIGINT          NULL,
    [resolutiontype]             VARCHAR (20)    NOT NULL,
    [contractid]                 BIGINT          NULL,
    [matchlevel]                 VARCHAR (20)    NULL,
    [expectedreimbursement]      DECIMAL (19, 4) NULL,
    [discrepancyamount]          DECIMAL (19, 4) NULL,
    [releasereasoncode]          VARCHAR (50)    NULL,
    [resolutionnote]             NVARCHAR (1000) NULL,
    [resolvedbyuserid]           INT             NOT NULL,
    [resolvedatutc]              DATETIME2 (3)   NOT NULL,
    [rowver]                     ROWVERSION      NOT NULL,
    [createddateutc]             DATETIME2 (3)   NULL,
    [modifieddateutc]            DATETIME2 (3)   NULL,
    CONSTRAINT [pk_unmatchedclaimresolution] PRIMARY KEY CLUSTERED ([unmatchedclaimresolutionid] ASC),
    CONSTRAINT [ck_unmatchedclaimresolution_shape] CHECK ([resolutiontype]='MATCHED' AND [contractid] IS NOT NULL OR [resolutiontype]='RELEASED' AND [contractid] IS NULL AND [releasereasoncode] IS NOT NULL),
    CONSTRAINT [ck_unmatchedclaimresolution_type] CHECK ([resolutiontype]='RELEASED' OR [resolutiontype]='MATCHED'),
    CONSTRAINT [fk_unmatchedclaimresolution_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]),
    CONSTRAINT [fk_unmatchedclaimresolution_contract] FOREIGN KEY ([contractid]) REFERENCES [fps].[contract] ([contractid]),
    CONSTRAINT [fk_unmatchedclaimresolution_resolvedby] FOREIGN KEY ([resolvedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [fk_unmatchedclaimresolution_unmatchedclaim] FOREIGN KEY ([unmatchedclaimid]) REFERENCES [fps].[unmatchedclaim] ([unmatchedclaimid]),
    CONSTRAINT [uq_unmatchedclaimresolution_claim] UNIQUE NONCLUSTERED ([claimid] ASC)
);
GO

CREATE NONCLUSTERED INDEX [ix_unmatchedclaimresolution_claim_amounts]
    ON [fps].[unmatchedclaimresolution]([claimid] ASC)
    INCLUDE([resolutiontype], [contractid], [expectedreimbursement], [discrepancyamount]);
GO

CREATE NONCLUSTERED INDEX [ix_unmatchedclaimresolution_resolvedat]
    ON [fps].[unmatchedclaimresolution]([resolvedatutc] ASC)
    INCLUDE([resolvedbyuserid], [resolutiontype]);
GO

