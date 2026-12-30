CREATE TABLE [fps].[unmatchedclaimcandidate] (
    [candidateid]      BIGINT         IDENTITY (1, 1) NOT NULL,
    [unmatchedclaimid] BIGINT         NOT NULL,
    [contractid]       BIGINT         NOT NULL,
    [matchedlevel]     VARCHAR (20)   NULL,
    [matchedvalue]     NVARCHAR (100) NULL,
    [createddateutc]   DATETIME2 (3)  NULL,
    CONSTRAINT [pk_unmatchedclaimcandidate] PRIMARY KEY CLUSTERED ([candidateid] ASC),
    CONSTRAINT [fk_unmatchedclaimcandidate_contract] FOREIGN KEY ([contractid]) REFERENCES [fps].[contract] ([contractid]),
    CONSTRAINT [fk_unmatchedclaimcandidate_unmatchedclaim] FOREIGN KEY ([unmatchedclaimid]) REFERENCES [fps].[unmatchedclaim] ([unmatchedclaimid]),
    CONSTRAINT [uq_unmatchedclaimcandidate] UNIQUE NONCLUSTERED ([unmatchedclaimid] ASC, [contractid] ASC)
);
GO

