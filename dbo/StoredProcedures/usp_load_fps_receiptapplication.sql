CREATE   PROCEDURE dbo.usp_load_fps_receiptapplication
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.receiptapplication ON;

    MERGE fps.receiptapplication AS t
    USING temp.receiptapplication AS s
        ON t.receiptapplicationid = s.receiptapplicationid

    WHEN MATCHED THEN
        UPDATE SET
            t.receiptid                  = s.receiptid,
            t.claimid                    = s.claimid,
            t.cashapplied                = s.cashapplied,
            t.copayapplied               = s.copayapplied,
            t.aramount                   = s.aramount,
            t.ingredientcostadjustment90 = s.ingredientcostadjustment90,
            t.dispensingfeeadjustment91  = s.dispensingfeeadjustment91,
            t.copayadjustment3           = s.copayadjustment3,
            t.poscharges130              = s.poscharges130,
            t.otheradjustment            = s.otheradjustment,
            t.adjustmentcodes            = LEFT(s.adjustmentcodes, 500),
            t.daystodeposit              = s.daystodeposit,
            t.createddateutc             = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            receiptapplicationid,
            receiptid,
            claimid,
            cashapplied,
            copayapplied,
            aramount,
            ingredientcostadjustment90,
            dispensingfeeadjustment91,
            copayadjustment3,
            poscharges130,
            otheradjustment,
            adjustmentcodes,
            daystodeposit,
            createddateutc
        )
        VALUES (
            s.receiptapplicationid,
            s.receiptid,
            s.claimid,
            s.cashapplied,
            s.copayapplied,
            s.aramount,
            s.ingredientcostadjustment90,
            s.dispensingfeeadjustment91,
            s.copayadjustment3,
            s.poscharges130,
            s.otheradjustment,
            LEFT(s.adjustmentcodes, 500),
            s.daystodeposit,
            s.createddateutc
        );

    SET IDENTITY_INSERT fps.receiptapplication OFF;
END;
GO

