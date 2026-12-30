CREATE   PROCEDURE dbo.usp_load_fps_case
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.[case] ON;

    MERGE fps.[case] AS t
    USING temp.[case] AS s
        ON t.caseid = s.caseid

    WHEN MATCHED THEN
        UPDATE SET
            t.claimid                     = s.claimid,
            t.casestatus                  = LEFT(s.casestatus, 50),
            t.assignedtouserid            = s.assignedtouserid,
            t.discrepancyamountatcreation = ISNULL(s.discrepancyamountatcreation, 0),
            t.filingdeadlinedate          = s.filingdeadlinedate,
            t.isoverpayment               = ISNULL(s.isoverpayment, 0),
            t.expectedreimbursement       = s.expectedreimbursement,
            t.expectedreimbursementsource = LEFT(s.expectedreimbursementsource, 20),
            t.billingstate                = LEFT(s.billingstate, 20),
            t.escalationstatus            = LEFT(s.escalationstatus, 50),
            t.escalatedbyuserid           = s.escalatedbyuserid,
            t.escalatedatutc              = s.escalatedatutc,
            t.openedatutc                 = s.openedatutc,
            t.closedatutc                 = s.closedatutc,
            t.closedbyuserid              = s.closedbyuserid,
            t.closurereasoncode           = LEFT(s.closurereasoncode, 50),
            t.createddateutc              = s.createddateutc,
            t.modifieddateutc             = s.modifieddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            caseid,
            claimid,
            casestatus,
            assignedtouserid,
            discrepancyamountatcreation,
            filingdeadlinedate,
            isoverpayment,
            expectedreimbursement,
            expectedreimbursementsource,
            billingstate,
            escalationstatus,
            escalatedbyuserid,
            escalatedatutc,
            openedatutc,
            closedatutc,
            closedbyuserid,
            closurereasoncode,
            createddateutc,
            modifieddateutc
        )
        VALUES (
            s.caseid,
            s.claimid,
            LEFT(s.casestatus, 50),
            s.assignedtouserid,
            ISNULL(s.discrepancyamountatcreation, 0),
            s.filingdeadlinedate,
            ISNULL(s.isoverpayment, 0),
            s.expectedreimbursement,
            LEFT(s.expectedreimbursementsource, 20),
            LEFT(s.billingstate, 20),
            LEFT(s.escalationstatus, 50),
            s.escalatedbyuserid,
            s.escalatedatutc,
            s.openedatutc,
            s.closedatutc,
            s.closedbyuserid,
            LEFT(s.closurereasoncode, 50),
            s.createddateutc,
            s.modifieddateutc
        );

    SET IDENTITY_INSERT fps.[case] OFF;
END;
GO

