CREATE   PROCEDURE dbo.ups_load_fps_receipt
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.receipt ON;

    MERGE fps.receipt AS t
    USING temp.receipt AS s
        ON t.receiptid = s.receiptid

    WHEN MATCHED THEN
        UPDATE SET
            t.carrierid                   = CAST(s.carrierid AS BIGINT),
            t.planid                      = CAST(s.planid AS BIGINT),
            t.checknumber                 = LEFT(s.checknumber, 50),
            t.receipttype                 = LEFT(s.receipttype, 50),
            t.depositdate                 = s.depositdate,
            t.receiptreferencenumber      = LEFT(s.receiptreferencenumber, 50),
            t.createddateutc              = s.createddateutc,
            t.readyforclientbilling       = ISNULL(s.readyforclientbilling, 0),
            t.readyforclientbillingatutc  = s.readyforclientbillingatutc,
            t.readyforclientbillinguserid = s.readyforclientbillinguserid

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            receiptid,
            carrierid,
            planid,
            checknumber,
            receipttype,
            depositdate,
            receiptreferencenumber,
            createddateutc,
            readyforclientbilling,
            readyforclientbillingatutc,
            readyforclientbillinguserid
        )
        VALUES (
            s.receiptid,
            CAST(s.carrierid AS BIGINT),
            CAST(s.planid AS BIGINT),
            LEFT(s.checknumber, 50),
            LEFT(s.receipttype, 50),
            s.depositdate,
            LEFT(s.receiptreferencenumber, 50),
            s.createddateutc,
            ISNULL(s.readyforclientbilling, 0),
            s.readyforclientbillingatutc,
            s.readyforclientbillinguserid
        );

    SET IDENTITY_INSERT fps.receipt OFF;
END;
GO

