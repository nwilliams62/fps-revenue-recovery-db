CREATE   PROCEDURE dbo.usp_load_fps_claim
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.claim ON;

    MERGE fps.claim AS t
    USING temp.claim AS s
        ON t.claimid = s.claimid

    WHEN MATCHED THEN
        UPDATE SET
            t.prescriptionid       = s.prescriptionid,
            t.planid               = CAST(s.planid AS BIGINT),
            t.claimreferencenumber = LEFT(s.claimreferencenumber, 50),
            t.filldate             = s.filldate,
            t.transmitteddate      = s.transmitteddate,
            t.cob                  = s.cob,
            t.refillnumber         = s.refillnumber,
            t.dawcode              = LEFT(s.dawcode, 5),
            t.quantitydispensed    = s.quantitydispensed,
            t.packsize             = s.packsize,
            t.dayssupply           = s.dayssupply,
            t.claimstatus          = LEFT(s.claimstatus, 50),
            t.createddateutc       = s.createddateutc,
            t.modifieddateutc      = s.modifieddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            claimid,
            prescriptionid,
            planid,
            claimreferencenumber,
            filldate,
            transmitteddate,
            cob,
            refillnumber,
            dawcode,
            quantitydispensed,
            packsize,
            dayssupply,
            claimstatus,
            createddateutc,
            modifieddateutc
        )
        VALUES (
            s.claimid,
            s.prescriptionid,
            CAST(s.planid AS BIGINT),
            LEFT(s.claimreferencenumber, 50),
            s.filldate,
            s.transmitteddate,
            s.cob,
            s.refillnumber,
            LEFT(s.dawcode, 5),
            s.quantitydispensed,
            s.packsize,
            s.dayssupply,
            LEFT(s.claimstatus, 50),
            s.createddateutc,
            s.modifieddateutc
        );

    SET IDENTITY_INSERT fps.claim OFF;
END;
GO

