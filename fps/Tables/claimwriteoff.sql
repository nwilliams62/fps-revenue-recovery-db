CREATE TABLE [fps].[claimwriteoff] (
    [claimwriteoffid] BIGINT          IDENTITY (1, 1) NOT NULL,
    [claimid]         BIGINT          NOT NULL,
    [sessionnumber]   VARCHAR (50)    NOT NULL,
    [transactiontype] VARCHAR (20)    NULL,
    [transactioncode] VARCHAR (50)    NULL,
    [glcode]          VARCHAR (50)    NULL,
    [writeoffpolicy]  NVARCHAR (250)  NULL,
    [writeoffamount]  DECIMAL (19, 4) NOT NULL,
    [writeoffdate]    DATE            NULL,
    [coordinatorname] NVARCHAR (200)  NULL,
    [weekendingdate]  DATE            NULL,
    [tags]            NVARCHAR (500)  NULL,
    [claimnotes]      NVARCHAR (MAX)  NULL,
    [createddateutc]  DATETIME2 (3)   NULL
);
GO

ALTER TABLE [fps].[claimwriteoff]
    ADD CONSTRAINT [pk_fv_claimwriteoff] PRIMARY KEY CLUSTERED ([claimwriteoffid] ASC);
GO

ALTER TABLE [fps].[claimwriteoff]
    ADD CONSTRAINT [fk_fv_claimwriteoff_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]);
GO

