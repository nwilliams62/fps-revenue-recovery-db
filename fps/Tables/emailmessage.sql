CREATE TABLE [fps].[emailmessage] (
    [emailmessageid]    BIGINT         IDENTITY (1, 1) NOT NULL,
    [graphmessageid]    VARCHAR (512)  NULL,
    [direction]         VARCHAR (10)   NOT NULL,
    [caseid]            BIGINT         NULL,
    [fromaddress]       NVARCHAR (320) NULL,
    [toaddress]         NVARCHAR (MAX) NULL,
    [subject]           NVARCHAR (500) NULL,
    [bodypreview]       NVARCHAR (MAX) NULL,
    [sentatutc]         DATETIME2 (3)  NULL,
    [receivedatutc]     DATETIME2 (3)  NULL,
    [processedatutc]    DATETIME2 (3)  NULL,
    [queuestatus]       VARCHAR (50)   NULL,
    [sentbyuserid]      INT            NULL,
    [templateid]        INT            NULL,
    [isread]            BIT            CONSTRAINT [df_emailmessage_isread] DEFAULT ((0)) NOT NULL,
    [createddateutc]    DATETIME2 (3)  NOT NULL,
    [dismissedatutc]    DATETIME2 (3)  NULL,
    [dismissedbyuserid] INT            NULL,
    [body]              NVARCHAR (MAX) NULL,
    CONSTRAINT [pk_emailmessage] PRIMARY KEY CLUSTERED ([emailmessageid] ASC),
    CONSTRAINT [fk_emailmessage_case] FOREIGN KEY ([caseid]) REFERENCES [fps].[case] ([caseid]),
    CONSTRAINT [fk_emailmessage_dismissedby] FOREIGN KEY ([dismissedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [fk_emailmessage_sentby] FOREIGN KEY ([sentbyuserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [fk_emailmessage_template] FOREIGN KEY ([templateid]) REFERENCES [shared].[emailtemplate] ([emailtemplateid])
);
GO

CREATE NONCLUSTERED INDEX [ix_emailmessage_unmatched]
    ON [fps].[emailmessage]([queuestatus] ASC, [receivedatutc] ASC) WHERE ([caseid] IS NULL);
GO

CREATE UNIQUE NONCLUSTERED INDEX [uq_emailmessage_graphmessageid]
    ON [fps].[emailmessage]([graphmessageid] ASC) WHERE ([graphmessageid] IS NOT NULL);
GO

CREATE NONCLUSTERED INDEX [ix_emailmessage_case]
    ON [fps].[emailmessage]([caseid] ASC, [sentatutc] ASC);
GO

