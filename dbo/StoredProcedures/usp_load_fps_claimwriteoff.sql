CREATE   PROCEDURE dbo.usp_load_fps_claimwriteoff
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.claimwriteoff ON;

    MERGE fps.claimwriteoff AS t
    USING temp.claimwriteoff AS s
        ON t.claimwriteoffid = s.claimwriteoffid

    WHEN MATCHED THEN
        UPDATE SET
            t.claimid         = s.claimid,
            t.sessionnumber   = LEFT(s.sessionnumber, 50),
            t.transactiontype = LEFT(s.transactiontype, 20),
            t.transactioncode = LEFT(s.transactioncode, 50),
            t.glcode          = LEFT(s.glcode, 50),
            t.writeoffpolicy  = LEFT(s.writeoffpolicy, 250),
            t.writeoffamount  = COALESCE(s.writeoffamount, 0),
            t.writeoffdate    = s.writeoffdate,
            t.coordinatorname = LEFT(s.coordinatorname, 200),
            t.weekendingdate  = s.weekendingdate,
            t.tags            = LEFT(s.tags, 500),
            t.claimnotes      = s.claimnotes,
            t.createddateutc  = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            claimwriteoffid,
            claimid,
            sessionnumber,
            transactiontype,
            transactioncode,
            glcode,
            writeoffpolicy,
            writeoffamount,
            writeoffdate,
            coordinatorname,
            weekendingdate,
            tags,
            claimnotes,
            createddateutc
        )
        VALUES (
            s.claimwriteoffid,
            s.claimid,
            LEFT(s.sessionnumber, 50),
            LEFT(s.transactiontype, 20),
            LEFT(s.transactioncode, 50),
            LEFT(s.glcode, 50),
            LEFT(s.writeoffpolicy, 250),
            COALESCE(s.writeoffamount, 0),
            s.writeoffdate,
            LEFT(s.coordinatorname, 200),
            s.weekendingdate,
            LEFT(s.tags, 500),
            s.claimnotes,
            s.createddateutc
        );

    SET IDENTITY_INSERT fps.claimwriteoff OFF;
END;
GO

