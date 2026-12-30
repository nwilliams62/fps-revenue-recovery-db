CREATE TABLE [shared].[emailtemplate] (
    [emailtemplateid]  INT              IDENTITY (1, 1) NOT NULL,
    [templatecode]     VARCHAR (64)     NOT NULL,
    [templatename]     NVARCHAR (200)   NOT NULL,
    [subjecttext]      NVARCHAR (500)   NULL,
    [bodytext]         NVARCHAR (MAX)   NULL,
    [isactive]         BIT              NOT NULL,
    [payerid]          UNIQUEIDENTIFIER NULL,
    [rowver]           ROWVERSION       NOT NULL,
    [createddateutc]   DATETIME2 (3)    NULL,
    [modifieddateutc]  DATETIME2 (3)    NULL,
    [modifiedbyuserid] INT              NULL
);
GO

ALTER TABLE [shared].[emailtemplate]
    ADD CONSTRAINT [df_emailtemplate_isactive] DEFAULT ((1)) FOR [isactive];
GO

ALTER TABLE [shared].[emailtemplate]
    ADD CONSTRAINT [pk_emailtemplate] PRIMARY KEY CLUSTERED ([emailtemplateid] ASC);
GO

ALTER TABLE [shared].[emailtemplate]
    ADD CONSTRAINT [uq_emailtemplate_code] UNIQUE NONCLUSTERED ([templatecode] ASC);
GO

ALTER TABLE [shared].[emailtemplate]
    ADD CONSTRAINT [fk_emailtemplate_modifiedby] FOREIGN KEY ([modifiedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [shared].[emailtemplate]
    ADD CONSTRAINT [fk_emailtemplate_payer] FOREIGN KEY ([payerid]) REFERENCES [shared].[payer] ([payerid]);
GO

