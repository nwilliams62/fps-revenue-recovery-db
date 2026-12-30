CREATE   PROCEDURE dbo.usp_load_fps_prescription
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.prescription ON;

    MERGE fps.prescription AS t
    USING temp.prescription AS s
        ON t.prescriptionid = s.prescriptionid

    WHEN MATCHED THEN
        UPDATE SET
            t.pharmacymapid  = s.pharmacymapid,
            t.patientid      = s.patientid,
            t.drugid         = s.drugid,
            t.rxnumber       = LEFT(s.rxnumber, 50),
            t.createddateutc = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            prescriptionid,
            pharmacymapid,
            patientid,
            drugid,
            rxnumber,
            createddateutc
        )
        VALUES (
            s.prescriptionid,
            s.pharmacymapid,
            s.patientid,
            s.drugid,
            LEFT(s.rxnumber, 50),
            s.createddateutc
        );

    SET IDENTITY_INSERT fps.prescription OFF;
END;
GO

