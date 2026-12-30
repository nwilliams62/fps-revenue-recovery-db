CREATE   PROCEDURE dbo.usp_load_shared_pharmacy
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT shared.pharmacy ON;

    MERGE shared.pharmacy AS t
    USING tempshared.pharmacy AS s
        ON t.pharmacyid = s.pharmacyid

    WHEN MATCHED THEN
        UPDATE SET
            t.providerid     = s.providerid,
            t.ncpdp          = LEFT(s.ncpdp, 20),
            t.pharmacyname   = LEFT(s.pharmacyname, 200),
            t.isactive       = s.isactive,
            t.createddateutc = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            pharmacyid,
            providerid,
            ncpdp,
            pharmacyname,
            isactive,
            createddateutc
        )
        VALUES (
            s.pharmacyid,
            s.providerid,
            LEFT(s.ncpdp, 20),
            LEFT(s.pharmacyname, 200),
            s.isactive,
            s.createddateutc
        );

    SET IDENTITY_INSERT shared.pharmacy OFF;
END;
GO

