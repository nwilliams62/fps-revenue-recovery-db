CREATE   PROCEDURE dbo.usp_load_fps_payerplan
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.payerplan ON;

    MERGE fps.payerplan AS t
    USING temp.payerplan AS s
        ON t.planid = s.planid

    WHEN MATCHED THEN
        UPDATE SET
            t.carrierid      = CAST(s.carrierid AS BIGINT),
            t.plancode       = LEFT(s.plancode, 50),
            t.planname       = LEFT(s.planname, 200),
            t.pcn            = LEFT(s.pcn, 50),
            t.networkid      = LEFT(s.networkid, 50),
            t.isactive       = ISNULL(s.isactive, 1),
            t.createddateutc = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            planid,
            carrierid,
            plancode,
            planname,
            pcn,
            networkid,
            isactive,
            createddateutc
        )
        VALUES (
            s.planid,
            CAST(s.carrierid AS BIGINT),
            LEFT(s.plancode, 50),
            LEFT(s.planname, 200),
            LEFT(s.pcn, 50),
            LEFT(s.networkid, 50),
            ISNULL(s.isactive, 1),
            s.createddateutc
        );

    SET IDENTITY_INSERT fps.payerplan OFF;
END;
GO

