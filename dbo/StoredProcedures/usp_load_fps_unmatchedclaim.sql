CREATE   PROCEDURE dbo.usp_load_fps_unmatchedclaim
AS
BEGIN
    SET NOCOUNT ON;

    SET IDENTITY_INSERT fps.unmatchedclaim ON;

    MERGE fps.unmatchedclaim AS t
    USING temp.unmatchedclaim AS s
        ON t.unmatchedclaimid = s.unmatchedclaimid

    WHEN MATCHED THEN
        UPDATE SET
            t.claimid             = s.claimid,
            t.unmatchedreasoncode = LEFT(s.unmatchedreasoncode, 50),
            t.matchlevelattempted = LEFT(s.matchlevelattempted, 20),
            t.detectedatutc       = s.detectedatutc,
            t.pipelinerunid       = LEFT(s.pipelinerunid, 100),
            t.createddateutc      = s.createddateutc,
            t.modifieddateutc     = s.modifieddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            unmatchedclaimid,
            claimid,
            unmatchedreasoncode,
            matchlevelattempted,
            detectedatutc,
            pipelinerunid,
            createddateutc,
            modifieddateutc
        )
        VALUES (
            s.unmatchedclaimid,
            s.claimid,
            LEFT(s.unmatchedreasoncode, 50),
            LEFT(s.matchlevelattempted, 20),
            s.detectedatutc,
            LEFT(s.pipelinerunid, 100),
            s.createddateutc,
            s.modifieddateutc
        );

    SET IDENTITY_INSERT fps.unmatchedclaim OFF;
END;
GO

