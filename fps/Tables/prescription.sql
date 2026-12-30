CREATE TABLE [fps].[prescription] (
    [prescriptionid] BIGINT        IDENTITY (1, 1) NOT NULL,
    [pharmacymapid]  BIGINT        NOT NULL,
    [patientid]      BIGINT        NULL,
    [drugid]         BIGINT        NOT NULL,
    [rxnumber]       VARCHAR (50)  NOT NULL,
    [createddateutc] DATETIME2 (3) NULL,
    CONSTRAINT [pk_fv_prescription] PRIMARY KEY CLUSTERED ([prescriptionid] ASC),
    CONSTRAINT [fk_fv_prescription_drug] FOREIGN KEY ([drugid]) REFERENCES [shared].[drug] ([drugid]),
    CONSTRAINT [fk_fv_prescription_patient] FOREIGN KEY ([patientid]) REFERENCES [fps].[patient] ([patientid]),
    CONSTRAINT [fk_fv_prescription_pharmacymap] FOREIGN KEY ([pharmacymapid]) REFERENCES [fps].[pharmacymap] ([pharmacymapid])
);
GO

CREATE NONCLUSTERED INDEX [ix_prescription_pharmacymapid]
    ON [fps].[prescription]([pharmacymapid] ASC);
GO


CREATE NONCLUSTERED INDEX [ix_prescription_rxnumber]
    ON [fps].[prescription]([rxnumber] ASC);
GO

