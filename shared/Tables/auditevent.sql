CREATE TABLE [shared].[auditevent] (
    [eventid]       BIGINT         IDENTITY (1, 1) NOT NULL,
    [occurredatutc] DATETIME2 (3)  NOT NULL,
    [actoruserid]   INT            NULL,
    [eventname]     VARCHAR (64)   NOT NULL,
    [entitytype]    VARCHAR (50)   NULL,
    [entityid]      VARCHAR (100)  NULL,
    [detail]        NVARCHAR (MAX) NULL
);
GO

ALTER TABLE [shared].[auditevent]
    ADD CONSTRAINT [pk_shared_auditevent] PRIMARY KEY CLUSTERED ([eventid] ASC);
GO

CREATE NONCLUSTERED INDEX [ix_shared_auditevent_eventname]
    ON [shared].[auditevent]([eventname] ASC, [occurredatutc] ASC);
GO

