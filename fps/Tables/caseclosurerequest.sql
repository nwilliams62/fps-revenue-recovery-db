CREATE TABLE [fps].[caseclosurerequest] (
    [caseclosurerequestid]       BIGINT          IDENTITY (1, 1) NOT NULL,
    [caseid]                     BIGINT          NOT NULL,
    [requeststatus]              VARCHAR (20)    NOT NULL,
    [requestedbyuserid]          INT             NOT NULL,
    [requestedatutc]             DATETIME2 (3)   NOT NULL,
    [requestreasoncode]          VARCHAR (50)    NULL,
    [requestcomment]             NVARCHAR (2000) NULL,
    [discrepancyamountatrequest] DECIMAL (19, 4) NOT NULL,
    [thresholdamountatrequest]   DECIMAL (19, 4) NOT NULL,
    [decidedbyuserid]            INT             NULL,
    [decidedatutc]               DATETIME2 (3)   NULL,
    [decisioncomment]            NVARCHAR (2000) NULL,
    [rowver]                     ROWVERSION      NOT NULL,
    [createddateutc]             DATETIME2 (3)   NULL,
    [modifieddateutc]            DATETIME2 (3)   NULL
);
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [pk_caseclosurerequest] PRIMARY KEY CLUSTERED ([caseclosurerequestid] ASC);
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [fk_caseclosurerequest_decidedby] FOREIGN KEY ([decidedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [fk_caseclosurerequest_reason] FOREIGN KEY ([requestreasoncode]) REFERENCES [fps].[closurereason] ([reasoncode]);
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [fk_caseclosurerequest_case] FOREIGN KEY ([caseid]) REFERENCES [fps].[case] ([caseid]);
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [fk_caseclosurerequest_requestedby] FOREIGN KEY ([requestedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]);
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [ck_caseclosurerequest_status] CHECK ([requeststatus]='Returned' OR [requeststatus]='Approved' OR [requeststatus]='Pending');
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [ck_caseclosurerequest_decision] CHECK ([requeststatus]='Pending' AND [decidedbyuserid] IS NULL AND [decidedatutc] IS NULL AND [decisioncomment] IS NULL OR [requeststatus]<>'Pending' AND [decidedbyuserid] IS NOT NULL AND [decidedatutc] IS NOT NULL AND [decisioncomment] IS NOT NULL AND len(ltrim(rtrim([decisioncomment])))>(0));
GO

CREATE NONCLUSTERED INDEX [ix_caseclosurerequest_pending]
    ON [fps].[caseclosurerequest]([requeststatus] ASC, [requestedatutc] ASC)
    INCLUDE([caseid], [requestedbyuserid], [discrepancyamountatrequest]);
GO

CREATE NONCLUSTERED INDEX [ix_caseclosurerequest_case]
    ON [fps].[caseclosurerequest]([caseid] ASC, [requestedatutc] ASC);
GO

CREATE UNIQUE NONCLUSTERED INDEX [uq_caseclosurerequest_one_pending]
    ON [fps].[caseclosurerequest]([caseid] ASC) WHERE ([requeststatus]='Pending');
GO

ALTER TABLE [fps].[caseclosurerequest]
    ADD CONSTRAINT [df_caseclosurerequest_status] DEFAULT ('Pending') FOR [requeststatus];
GO

