CREATE   PROCEDURE dbo.usp_load_shared_carrier
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT shared.carrier ON;

    MERGE shared.carrier AS t
    USING tempshared.carrier AS s
        ON t.carrierid = s.carrierid

    WHEN MATCHED THEN
        UPDATE SET
            t.carriergroupid = s.carriergroupid,
            t.carriercode    = LEFT(s.carriercode, 20),
            t.carriername    = LEFT(s.carriername, 200),
            t.isactive       = ISNULL(s.isactive, 1)

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            carrierid,
            carriergroupid,
            carriercode,
            carriername,
            isactive
        )
        VALUES (
            s.carrierid,
            s.carriergroupid,
            LEFT(s.carriercode, 20),
            LEFT(s.carriername, 200),
            ISNULL(s.isactive, 1)
        );

    SET IDENTITY_INSERT shared.carrier OFF;
END;
GO

