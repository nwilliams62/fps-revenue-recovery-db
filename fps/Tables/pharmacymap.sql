CREATE TABLE [fps].[pharmacymap] (
    [pharmacymapid]  BIGINT         IDENTITY (1, 1) NOT NULL,
    [pharmacyid]     BIGINT         NOT NULL,
    [storeid]        VARCHAR (20)   NOT NULL,
    [storegroupname] NVARCHAR (200) NULL,
    [isactive]       BIT            NOT NULL,
    [rowver]         ROWVERSION     NOT NULL,
    CONSTRAINT [pk_fv_pharmacymap] PRIMARY KEY CLUSTERED ([pharmacymapid] ASC),
    CONSTRAINT [fk_fv_pharmacymap_pharmacy] FOREIGN KEY ([pharmacyid]) REFERENCES [shared].[pharmacy] ([pharmacyid])
);
GO

CREATE NONCLUSTERED INDEX [ix_pharmacymap_pharmacyid]
    ON [fps].[pharmacymap]([pharmacyid] ASC);
GO

