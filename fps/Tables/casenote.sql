CREATE TABLE [fps].[casenote] (
    [casenoteid]      BIGINT         IDENTITY (1, 1) NOT NULL,
    [caseid]          BIGINT         NOT NULL,
    [notetype]        VARCHAR (50)   NOT NULL,
    [notetext]        NVARCHAR (MAX) NOT NULL,
    [createdbyuserid] INT            NULL,
    [createddateutc]  DATETIME2 (3)  NOT NULL
);
GO

ALTER TABLE [fps].[casenote]
    ADD CONSTRAINT [fk_casenote_case] FOREIGN KEY ([caseid]) REFERENCES [fps].[case] ([caseid]);
GO

ALTER TABLE [fps].[casenote]
    ADD CONSTRAINT [fk_casenote_createdby] FOREIGN KEY ([createdbyuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

CREATE NONCLUSTERED INDEX [ix_casenote_case]
    ON [fps].[casenote]([caseid] ASC, [createddateutc] ASC);
GO

ALTER TABLE [fps].[casenote]
    ADD CONSTRAINT [pk_casenote] PRIMARY KEY CLUSTERED ([casenoteid] ASC);
GO

