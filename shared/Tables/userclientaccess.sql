CREATE TABLE [shared].[userclientaccess] (
    [userclientaccessid] INT           IDENTITY (1, 1) NOT NULL,
    [appuserid]          INT           NOT NULL,
    [clientid]           INT           NOT NULL,
    [createddateutc]     DATETIME2 (3) NULL
);
GO

ALTER TABLE [shared].[userclientaccess]
    ADD CONSTRAINT [fk_userclientaccess_appuser] FOREIGN KEY ([appuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [shared].[userclientaccess]
    ADD CONSTRAINT [fk_userclientaccess_client] FOREIGN KEY ([clientid]) REFERENCES [shared].[client] ([clientid]);
GO

ALTER TABLE [shared].[userclientaccess]
    ADD CONSTRAINT [uq_userclientaccess] UNIQUE NONCLUSTERED ([appuserid] ASC, [clientid] ASC);
GO

ALTER TABLE [shared].[userclientaccess]
    ADD CONSTRAINT [pk_userclientaccess] PRIMARY KEY CLUSTERED ([userclientaccessid] ASC);
GO

