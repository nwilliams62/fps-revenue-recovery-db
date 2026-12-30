CREATE TABLE [fps].[claimcorrection] (
    [claimcorrectionid]  BIGINT         IDENTITY (1, 1) NOT NULL,
    [claimid]            BIGINT         NOT NULL,
    [correctedfieldname] VARCHAR (128)  NOT NULL,
    [correctedvalue]     NVARCHAR (400) NULL,
    [reasontext]         NVARCHAR (MAX) NULL,
    [issuperseded]       BIT            NOT NULL,
    [createdbyuserid]    INT            NULL,
    [createddateutc]     DATETIME2 (3)  NOT NULL
);
GO

ALTER TABLE [fps].[claimcorrection]
    ADD CONSTRAINT [pk_claimcorrection] PRIMARY KEY CLUSTERED ([claimcorrectionid] ASC);
GO

ALTER TABLE [fps].[claimcorrection]
    ADD CONSTRAINT [fk_claimcorrection_createdby] FOREIGN KEY ([createdbyuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [fps].[claimcorrection]
    ADD CONSTRAINT [fk_claimcorrection_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]);
GO

CREATE NONCLUSTERED INDEX [ix_claimcorrection_claim]
    ON [fps].[claimcorrection]([claimid] ASC) WHERE ([issuperseded]=(0));
GO

ALTER TABLE [fps].[claimcorrection]
    ADD CONSTRAINT [df_claimcorrection_superseded] DEFAULT ((0)) FOR [issuperseded];
GO

