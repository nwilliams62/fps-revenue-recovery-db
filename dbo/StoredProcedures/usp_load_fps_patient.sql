CREATE   PROCEDURE dbo.usp_load_fps_patient
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.patient ON;

    MERGE fps.patient AS t
    USING temp.patient AS s
        ON t.patientid = s.patientid

    WHEN MATCHED THEN
        UPDATE SET
            t.cardholderid    = LEFT(s.cardholderid, 50),
            t.patientname     = LEFT(s.patientname, 200),
            t.patientgroup    = LEFT(s.patientgroup, 50),
            t.dateofbirth     = s.dateofbirth,
            t.createddateutc  = s.createddateutc,
            t.modifieddateutc = s.modifieddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            patientid,
            cardholderid,
            patientname,
            patientgroup,
            dateofbirth,
            createddateutc,
            modifieddateutc
        )
        VALUES (
            s.patientid,
            LEFT(s.cardholderid, 50),
            LEFT(s.patientname, 200),
            LEFT(s.patientgroup, 50),
            s.dateofbirth,
            s.createddateutc,
            s.modifieddateutc
        );

    SET IDENTITY_INSERT fps.patient OFF;
END;
GO

