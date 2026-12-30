
CREATE   PROCEDURE [dbo].[usp_load_shared_provider]
AS
BEGIN
    SET NOCOUNT ON;

    --SET IDENTITY_INSERT shared.provider ON;
	SET IDENTITY_INSERT temp.test_provider ON;

	 MERGE temp.test_provider AS t
    --MERGE shared.provider AS t
    USING tempshared.provider AS s
        ON t.providerid = s.providerid

    WHEN MATCHED THEN
        UPDATE SET
            t.npi            = LEFT(s.npi, 20),
            t.providername   = LEFT(s.providername, 200),
            t.isactive       = s.isactive,
            t.createddateutc = s.createddateutc

    WHEN NOT MATCHED BY TARGET THEN
        INSERT (
            providerid,
            npi,
            providername,
            isactive,
            createddateutc
        )
        VALUES (
            s.providerid,
            LEFT(s.npi, 20),
            LEFT(s.providername, 200),
            s.isactive,
            s.createddateutc
        );

    --SET IDENTITY_INSERT shared.provider OFF;
	SET IDENTITY_INSERT temp.test_provider OFF;
END;
GO

