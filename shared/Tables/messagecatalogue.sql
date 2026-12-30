CREATE TABLE [shared].[messagecatalogue] (
    [messagecatalogueid] INT            IDENTITY (1, 1) NOT NULL,
    [messagekey]         VARCHAR (128)  NOT NULL,
    [messagetext]        NVARCHAR (MAX) NOT NULL,
    [description]        NVARCHAR (400) NULL,
    [isactive]           BIT            NOT NULL,
    [rowver]             ROWVERSION     NOT NULL,
    [createddateutc]     DATETIME2 (3)  NULL,
    [modifieddateutc]    DATETIME2 (3)  NULL,
    [modifiedbyuserid]   INT            NULL
);
GO

ALTER TABLE [shared].[messagecatalogue]
    ADD CONSTRAINT [pk_messagecatalogue] PRIMARY KEY CLUSTERED ([messagecatalogueid] ASC);
GO

ALTER TABLE [shared].[messagecatalogue]
    ADD CONSTRAINT [fk_messagecatalogue_modifiedby] FOREIGN KEY ([modifiedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [shared].[messagecatalogue]
    ADD CONSTRAINT [df_messagecatalogue_isactive] DEFAULT ((1)) FOR [isactive];
GO

ALTER TABLE [shared].[messagecatalogue]
    ADD CONSTRAINT [uq_messagecatalogue_key] UNIQUE NONCLUSTERED ([messagekey] ASC);
GO

