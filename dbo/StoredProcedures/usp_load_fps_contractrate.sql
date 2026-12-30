CREATE   PROCEDURE dbo.usp_load_fps_contractrate
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.contractrate ON;

    MERGE fps.contractrate AS t
    USING temp.contractrate AS s
    ON t.contractrateid = s.contractrateid

    WHEN MATCHED THEN
        UPDATE SET
            t.drugid            = s.drugid,
            t.contractid        = CAST(s.contractid AS BIGINT),
            t.rateperunit       = s.rateperunit,
            t.ratetype          = LEFT(ISNULL(s.ratetype, 'mac'), 20),
            t.ratesource        = LEFT(ISNULL(s.ratesource, 'manual'), 20),
            t.awpsnapshotdate   = s.awpsnapshotdate,
            t.effectivefromdate = s.effectivefromdate,
            t.effectivetodate   = s.effectivetodate,
            t.isactive          = ISNULL(s.isactive, 1),
            t.ratecategory      = LEFT(s.ratecategory, 100),
            t.flexrateber       = ISNULL(s.flexrateber, 0),
            t.flexrateger       = ISNULL(s.flexrateger, 0),
            t.vaccine           = ISNULL(s.vaccine, 0),
            t.plantype          = LEFT(ISNULL(s.plantype, 'commercial'), 100),
            t.createddateutc    = s.createddateutc,
            t.modifieddateutc   = s.modifieddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            contractrateid,
            drugid,
            contractid,
            rateperunit,
            ratetype,
            ratesource,
            awpsnapshotdate,
            effectivefromdate,
            effectivetodate,
            isactive,
            ratecategory,
            flexrateber,
            flexrateger,
            vaccine,
            plantype,
            createddateutc,
            modifieddateutc
        )
        VALUES (
            s.contractrateid,
            s.drugid,
            CAST(s.contractid AS BIGINT),
            s.rateperunit,
            LEFT(ISNULL(s.ratetype, 'mac'), 20),
            LEFT(ISNULL(s.ratesource, 'manual'), 20),
            s.awpsnapshotdate,
            s.effectivefromdate,
            s.effectivetodate,
            ISNULL(s.isactive, 1),
            LEFT(s.ratecategory, 100),
            ISNULL(s.flexrateber, 0),
            ISNULL(s.flexrateger, 0),
            ISNULL(s.vaccine, 0),
            LEFT(ISNULL(s.plantype, 'commercial'), 100),
            s.createddateutc,
            s.modifieddateutc
        );

    SET IDENTITY_INSERT fps.contractrate OFF;
END;
GO

