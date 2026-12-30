CREATE TABLE [shared].[client] (
    [clientid]                           INT             IDENTITY (1, 1) NOT NULL,
    [clientcode]                         VARCHAR (50)    NOT NULL,
    [clientname]                         NVARCHAR (200)  NOT NULL,
    [schemaname]                         [sysname]       NOT NULL,
    [isactive]                           BIT             NOT NULL,
    [createddateutc]                     DATETIME2 (3)   NULL,
    [modifieddateutc]                    DATETIME2 (3)   NULL,
    [contingencyfeerate]                 DECIMAL (9, 6)  NULL,
    [closurethresholdamount]             DECIMAL (19, 4) NULL,
    [isprovisioned]                      BIT             NOT NULL,
    [mailboxaddress]                     NVARCHAR (320)  NULL,
    [followupreminderdays]               INT             NOT NULL,
    [timelyfilingdefaultdays]            INT             NOT NULL,
    [overpaymentflaggingenabled]         BIT             NOT NULL,
    [caseagingthresholddays]             INT             NULL,
    [fullcoveragetolerancepercent]       DECIMAL (9, 6)  NOT NULL,
    [fullcoveragetoleranceceilingamount] DECIMAL (19, 4) NOT NULL,
    [rowver]                             ROWVERSION      NOT NULL
);
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [pk_client] PRIMARY KEY CLUSTERED ([clientid] ASC);
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_overpaymentflagging] DEFAULT ((1)) FOR [overpaymentflaggingenabled];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_tolerancepercent] DEFAULT ((0)) FOR [fullcoveragetolerancepercent];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_followupreminderdays] DEFAULT ((14)) FOR [followupreminderdays];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_timelyfilingdefaultdays] DEFAULT ((90)) FOR [timelyfilingdefaultdays];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_isactive] DEFAULT ((1)) FOR [isactive];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_toleranceceiling] DEFAULT ((0)) FOR [fullcoveragetoleranceceilingamount];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [df_client_isprovisioned] DEFAULT ((0)) FOR [isprovisioned];
GO

ALTER TABLE [shared].[client]
    ADD CONSTRAINT [uq_client_clientcode] UNIQUE NONCLUSTERED ([clientcode] ASC);
GO

