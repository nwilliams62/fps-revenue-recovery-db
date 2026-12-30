CREATE TABLE [fps].[case] (
    [caseid]                       BIGINT          IDENTITY (1, 1) NOT NULL,
    [claimid]                      BIGINT          NOT NULL,
    [casestatus]                   VARCHAR (50)    NOT NULL,
    [assignedtouserid]             INT             NULL,
    [discrepancyamountatcreation]  DECIMAL (19, 4) NOT NULL,
    [filingdeadlinedate]           DATE            NULL,
    [isoverpayment]                BIT             CONSTRAINT [df_case_isoverpayment] DEFAULT ((0)) NOT NULL,
    [expectedreimbursement]        DECIMAL (19, 4) NULL,
    [expectedreimbursementsource]  VARCHAR (20)    NULL,
    [billingstate]                 VARCHAR (20)    NULL,
    [escalationstatus]             VARCHAR (50)    NULL,
    [escalatedbyuserid]            INT             NULL,
    [escalatedatutc]               DATETIME2 (3)   NULL,
    [openedatutc]                  DATETIME2 (3)   NOT NULL,
    [closedatutc]                  DATETIME2 (3)   NULL,
    [closedbyuserid]               INT             NULL,
    [closurereasoncode]            VARCHAR (50)    NULL,
    [rowver]                       ROWVERSION      NOT NULL,
    [createddateutc]               DATETIME2 (3)   NULL,
    [modifieddateutc]              DATETIME2 (3)   NULL,
    [currentdiscrepancyamount]     DECIMAL (19, 4) NULL,
    [pendingpayerresponsesetatutc] DATETIME2 (3)   NULL,
    [exportedtofinanceatutc]       DATETIME2 (3)   NULL,
    CONSTRAINT [pk_case] PRIMARY KEY CLUSTERED ([caseid] ASC),
    CONSTRAINT [fk_case_assignedto] FOREIGN KEY ([assignedtouserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [fk_case_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]),
    CONSTRAINT [fk_case_closedby] FOREIGN KEY ([closedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [fk_case_closurereason] FOREIGN KEY ([closurereasoncode]) REFERENCES [fps].[closurereason] ([reasoncode]),
    CONSTRAINT [fk_case_escalatedby] FOREIGN KEY ([escalatedbyuserid]) REFERENCES [shared].[appuser] ([appuserid])
);
GO

CREATE NONCLUSTERED INDEX [ix_case_claim]
    ON [fps].[case]([claimid] ASC);
GO

CREATE NONCLUSTERED INDEX [ix_case_status_assignedto]
    ON [fps].[case]([casestatus] ASC, [assignedtouserid] ASC)
    INCLUDE([filingdeadlinedate], [discrepancyamountatcreation]);
GO

