CREATE TABLE [fps].[auditevent] (
    [eventid]       BIGINT         IDENTITY (1, 1) NOT NULL,
    [occurredatutc] DATETIME2 (3)  NOT NULL,
    [actoruserid]   INT            NULL,
    [eventname]     VARCHAR (64)   NOT NULL,
    [entitytype]    VARCHAR (50)   NULL,
    [entityid]      VARCHAR (100)  NULL,
    [detail]        NVARCHAR (MAX) NULL
);
GO

CREATE NONCLUSTERED INDEX [ix_auditevent_eventname]
    ON [fps].[auditevent]([eventname] ASC, [occurredatutc] ASC);
GO

CREATE NONCLUSTERED INDEX [ix_auditevent_entity]
    ON [fps].[auditevent]([entitytype] ASC, [entityid] ASC, [occurredatutc] ASC);
GO

ALTER TABLE [fps].[auditevent]
    ADD CONSTRAINT [pk_auditevent] PRIMARY KEY CLUSTERED ([eventid] ASC);
GO

