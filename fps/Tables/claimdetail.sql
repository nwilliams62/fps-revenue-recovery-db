CREATE TABLE [fps].[claimdetail] (
    [claimid]                  BIGINT          NOT NULL,
    [transactionprice]         DECIMAL (19, 4) NULL,
    [copay]                    DECIMAL (19, 4) NULL,
    [margin]                   DECIMAL (19, 4) NULL,
    [tcpdisp]                  DECIMAL (19, 4) NULL,
    [contractedrate]           DECIMAL (19, 4) NULL,
    [adjustmentamount]         DECIMAL (19, 4) NULL,
    [adjustedawppercent]       DECIMAL (12, 8) NULL,
    [winamount]                DECIMAL (19, 4) NULL,
    [costbasisdetermination]   NVARCHAR (200)  NULL,
    [accountsreceivable]       DECIMAL (19, 4) NULL,
    [ingredientcostsubmitted]  DECIMAL (19, 4) NULL,
    [awprx]                    DECIMAL (19, 4) NULL,
    [ingredientrevenue]        DECIMAL (19, 4) NULL,
    [ingredientrevenueperunit] DECIMAL (19, 6) NULL,
    [pgprx]                    DECIMAL (19, 4) NULL,
    [pgpperunit]               DECIMAL (19, 6) NULL,
    [percentoffawp]            DECIMAL (12, 8) NULL,
    [tax]                      DECIMAL (19, 4) NULL,
    [acquisitioncost]          DECIMAL (19, 4) NULL,
    [dispensingfee]            DECIMAL (19, 4) NULL,
    [usualandcustomarycharge]  DECIMAL (19, 4) NULL,
    [sourcecashapplied]        DECIMAL (19, 4) NULL,
    [sourcewriteoffs]          DECIMAL (19, 4) NULL,
    [checked]                  BIT             NULL,
    [claimdiscrepancy]         BIT             NULL,
    [notes]                    NVARCHAR (MAX)  NULL,
    [reviewernotes]            NVARCHAR (MAX)  NULL,
    [rowver]                   ROWVERSION      NOT NULL
);
GO

ALTER TABLE [fps].[claimdetail]
    ADD CONSTRAINT [pk_fv_claimdetail] PRIMARY KEY CLUSTERED ([claimid] ASC);
GO

ALTER TABLE [fps].[claimdetail]
    ADD CONSTRAINT [fk_fv_claimdetail_claim] FOREIGN KEY ([claimid]) REFERENCES [fps].[claim] ([claimid]);
GO

