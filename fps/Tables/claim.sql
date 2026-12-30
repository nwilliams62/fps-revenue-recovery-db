CREATE TABLE [fps].[claim] (
    [claimid]              BIGINT          IDENTITY (1, 1) NOT NULL,
    [prescriptionid]       BIGINT          NOT NULL,
    [planid]               BIGINT          NOT NULL,
    [claimreferencenumber] VARCHAR (50)    NULL,
    [filldate]             DATE            NOT NULL,
    [transmitteddate]      DATE            NULL,
    [cob]                  SMALLINT        NULL,
    [refillnumber]         SMALLINT        NULL,
    [dawcode]              VARCHAR (5)     NULL,
    [quantitydispensed]    DECIMAL (18, 4) NULL,
    [packsize]             DECIMAL (18, 4) NULL,
    [dayssupply]           SMALLINT        NULL,
    [claimstatus]          VARCHAR (50)    NULL,
    [createddateutc]       DATETIME2 (3)   NULL,
    [modifieddateutc]      DATETIME2 (3)   NULL,
    [primaryclaimid]       BIGINT          NULL,
    CONSTRAINT [pk_fv_claim] PRIMARY KEY CLUSTERED ([claimid] ASC),
    CONSTRAINT [fk_fv_claim_plan] FOREIGN KEY ([planid]) REFERENCES [fps].[payerplan] ([planid]),
    CONSTRAINT [fk_fv_claim_prescription] FOREIGN KEY ([prescriptionid]) REFERENCES [fps].[prescription] ([prescriptionid]),
    CONSTRAINT [fk_fv_claim_primaryclaim] FOREIGN KEY ([primaryclaimid]) REFERENCES [fps].[claim] ([claimid])
);
GO

CREATE NONCLUSTERED INDEX [ix_claim_filldate]
    ON [fps].[claim]([filldate] ASC);
GO


CREATE NONCLUSTERED INDEX [ix_claim_prescriptionid]
    ON [fps].[claim]([prescriptionid] ASC);
GO


CREATE NONCLUSTERED INDEX [ix_claim_primaryclaimid]
    ON [fps].[claim]([primaryclaimid] ASC);
GO

