CREATE   PROCEDURE dbo.usp_load_shared_drug
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT shared.drug ON;

    MERGE shared.drug AS t
    USING tempshared.drug AS s
        ON t.drugid = s.drugid

    WHEN MATCHED THEN
        UPDATE SET
            t.ndc             = LEFT(s.ndc, 20),
            t.drugdescription = LEFT(s.drugdescription, 500),
            t.brandgeneric    = LEFT(s.brandgeneric, 20),
            t.awpperunit      = CAST(s.awpperunit AS DECIMAL(19,6)),
            t.wacperunit      = CAST(s.wacperunit AS DECIMAL(19,6)),
            t.awppercent      = CAST(s.awppercent AS DECIMAL(12,8)),
            t.percentoffawp   = CAST(s.percentoffawp AS DECIMAL(12,8)),
            t.lastawpupdate   = s.lastawpupdate,
            t.isactive        = ISNULL(s.isactive, 1),
            t.createddateutc  = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            drugid,
            ndc,
            drugdescription,
            brandgeneric,
            awpperunit,
            wacperunit,
            awppercent,
            percentoffawp,
            lastawpupdate,
            isactive,
            createddateutc
        )
        VALUES (
            s.drugid,
            LEFT(s.ndc, 20),
            LEFT(s.drugdescription, 500),
            LEFT(s.brandgeneric, 20),
            CAST(s.awpperunit AS DECIMAL(19,6)),
            CAST(s.wacperunit AS DECIMAL(19,6)),
            CAST(s.awppercent AS DECIMAL(12,8)),
            CAST(s.percentoffawp AS DECIMAL(12,8)),
            s.lastawpupdate,
            ISNULL(s.isactive, 1),
            s.createddateutc
        );

    SET IDENTITY_INSERT shared.drug OFF;
END;
GO

