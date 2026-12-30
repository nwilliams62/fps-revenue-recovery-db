CREATE   PROCEDURE dbo.usp_load_fps_pharmacymap
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.pharmacymap ON;

    MERGE fps.pharmacymap AS t
    USING temp.pharmacymap AS s
        ON t.pharmacymapid = s.pharmacymapid

    WHEN MATCHED THEN
        UPDATE SET
            t.pharmacyid     = s.pharmacyid,
            t.storeid        = LEFT(s.storeid, 20),
            t.storegroupname = LEFT(s.storegroupname, 200),
            t.isactive       = ISNULL(s.isactive, 1)

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            pharmacymapid,
            pharmacyid,
            storeid,
            storegroupname,
            isactive
        )
        VALUES (
            s.pharmacymapid,
            s.pharmacyid,
            LEFT(s.storeid, 20),
            LEFT(s.storegroupname, 200),
            ISNULL(s.isactive, 1)
        );

    SET IDENTITY_INSERT fps.pharmacymap OFF;
END;
GO

