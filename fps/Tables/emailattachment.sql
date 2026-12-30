CREATE TABLE [fps].[emailattachment] (
    [emailattachmentid] BIGINT          IDENTITY (1, 1) NOT NULL,
    [emailmessageid]    BIGINT          NOT NULL,
    [filename]          NVARCHAR (400)  NOT NULL,
    [contenttype]       VARCHAR (255)   NULL,
    [sizebytes]         BIGINT          NULL,
    [blobpath]          NVARCHAR (1000) NOT NULL,
    [createddateutc]    DATETIME2 (3)   NOT NULL
);
GO

CREATE NONCLUSTERED INDEX [ix_emailattachment_message]
    ON [fps].[emailattachment]([emailmessageid] ASC);
GO

ALTER TABLE [fps].[emailattachment]
    ADD CONSTRAINT [pk_emailattachment] PRIMARY KEY CLUSTERED ([emailattachmentid] ASC);
GO

ALTER TABLE [fps].[emailattachment]
    ADD CONSTRAINT [fk_emailattachment_message] FOREIGN KEY ([emailmessageid]) REFERENCES [fps].[emailmessage] ([emailmessageid]);
GO

