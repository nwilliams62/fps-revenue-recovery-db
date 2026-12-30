CREATE TABLE [tempshared].[client] (
    [clientid]                           INT             NULL,
    [clientcode]                         NVARCHAR (MAX)  NULL,
    [clientname]                         NVARCHAR (MAX)  NULL,
    [schemaname]                         NVARCHAR (MAX)  NULL,
    [isactive]                           BIT             NULL,
    [createddateutc]                     DATETIME2 (7)   NULL,
    [modifieddateutc]                    DATETIME2 (7)   NULL,
    [contingencyfeerate]                 DECIMAL (9, 6)  NULL,
    [closurethresholdamount]             DECIMAL (19, 4) NULL,
    [isprovisioned]                      BIT             NULL,
    [mailboxaddress]                     NVARCHAR (MAX)  NULL,
    [followupreminderdays]               INT             NULL,
    [timelyfilingdefaultdays]            INT             NULL,
    [overpaymentflaggingenabled]         BIT             NULL,
    [caseagingthresholddays]             INT             NULL,
    [fullcoveragetolerancepercent]       DECIMAL (9, 6)  NULL,
    [fullcoveragetoleranceceilingamount] DECIMAL (19, 4) NULL
);
GO

