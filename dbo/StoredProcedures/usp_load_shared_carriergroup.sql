CREATE   PROCEDURE dbo.usp_load_shared_carriergroup
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT shared.carriergroup ON;

    MERGE shared.carriergroup AS t
    USING tempshared.carriergroup AS s
        ON t.carriergroupid = s.carriergroupid

    WHEN MATCHED THEN
        UPDATE SET
            t.carriergroupcode = LEFT(s.carriergroupcode, 20),
            t.carriergroupname = LEFT(s.carriergroupname, 200),
            t.isactive         = ISNULL(s.isactive, 1)

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            carriergroupid,
            carriergroupcode,
            carriergroupname,
            isactive
        )
        VALUES (
            s.carriergroupid,
            LEFT(s.carriergroupcode, 20),
            LEFT(s.carriergroupname, 200),
            ISNULL(s.isactive, 1)
        );

    SET IDENTITY_INSERT shared.carriergroup OFF;
END;
GO

