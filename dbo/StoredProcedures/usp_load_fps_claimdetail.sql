CREATE   PROCEDURE dbo.usp_load_fps_claimdetail
AS
BEGIN
    SET NOCOUNT ON;

    MERGE fps.claimdetail AS t
    USING temp.claimdetail AS s
        ON t.claimid = s.claimid

    WHEN MATCHED THEN
        UPDATE SET
            t.transactionprice         = s.transactionprice,
            t.copay                    = s.copay,
            t.margin                   = s.margin,
            t.tcpdisp                  = s.tcpdisp,
            t.contractedrate           = s.contractedrate,
            t.adjustmentamount         = s.adjustmentamount,
            t.adjustedawppercent       = s.adjustedawppercent,
            t.winamount                = s.winamount,
            t.costbasisdetermination   = LEFT(s.costbasisdetermination, 200),
            t.accountsreceivable       = s.accountsreceivable,
            t.ingredientcostsubmitted  = s.ingredientcostsubmitted,
            t.awprx                    = s.awprx,
            t.ingredientrevenue        = s.ingredientrevenue,
            t.ingredientrevenueperunit = s.ingredientrevenueperunit,
            t.pgprx                    = s.pgprx,
            t.pgpperunit               = s.pgpperunit,
            t.percentoffawp            = s.percentoffawp,
            t.tax                      = s.tax,
            t.acquisitioncost          = s.acquisitioncost,
            t.dispensingfee            = s.dispensingfee,
            t.usualandcustomarycharge  = s.usualandcustomarycharge,
            t.sourcecashapplied        = s.sourcecashapplied,
            t.sourcewriteoffs          = s.sourcewriteoffs,
            t.checked                  = s.checked,
            t.claimdiscrepancy         = s.claimdiscrepancy,
            t.notes                    = s.notes,
            t.reviewernotes            = s.reviewernotes

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            claimid,
            transactionprice,
            copay,
            margin,
            tcpdisp,
            contractedrate,
            adjustmentamount,
            adjustedawppercent,
            winamount,
            costbasisdetermination,
            accountsreceivable,
            ingredientcostsubmitted,
            awprx,
            ingredientrevenue,
            ingredientrevenueperunit,
            pgprx,
            pgpperunit,
            percentoffawp,
            tax,
            acquisitioncost,
            dispensingfee,
            usualandcustomarycharge,
            sourcecashapplied,
            sourcewriteoffs,
            checked,
            claimdiscrepancy,
            notes,
            reviewernotes
        )
        VALUES (
            s.claimid,
            s.transactionprice,
            s.copay,
            s.margin,
            s.tcpdisp,
            s.contractedrate,
            s.adjustmentamount,
            s.adjustedawppercent,
            s.winamount,
            LEFT(s.costbasisdetermination, 200),
            s.accountsreceivable,
            s.ingredientcostsubmitted,
            s.awprx,
            s.ingredientrevenue,
            s.ingredientrevenueperunit,
            s.pgprx,
            s.pgpperunit,
            s.percentoffawp,
            s.tax,
            s.acquisitioncost,
            s.dispensingfee,
            s.usualandcustomarycharge,
            s.sourcecashapplied,
            s.sourcewriteoffs,
            s.checked,
            s.claimdiscrepancy,
            s.notes,
            s.reviewernotes
        );

END;
GO

