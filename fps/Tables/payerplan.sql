CREATE TABLE [fps].[payerplan] (
    [planid]         BIGINT         IDENTITY (1, 1) NOT NULL,
    [carrierid]      BIGINT         NOT NULL,
    [plancode]       VARCHAR (50)   NULL,
    [planname]       NVARCHAR (200) NULL,
    [pcn]            VARCHAR (50)   NULL,
    [networkid]      VARCHAR (50)   NULL,
    [isactive]       BIT            NOT NULL,
    [createddateutc] DATETIME2 (3)  NULL,
    [rowver]         ROWVERSION     NOT NULL,
    CONSTRAINT [pk_fv_plan] PRIMARY KEY CLUSTERED ([planid] ASC),
    CONSTRAINT [fk_fv_plan_carrier] FOREIGN KEY ([carrierid]) REFERENCES [shared].[carrier] ([carrierid])
);
GO

