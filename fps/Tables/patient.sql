CREATE TABLE [fps].[patient] (
    [patientid]       BIGINT         IDENTITY (1, 1) NOT NULL,
    [cardholderid]    VARCHAR (50)   NOT NULL,
    [patientname]     NVARCHAR (200) NULL,
    [patientgroup]    VARCHAR (50)   NULL,
    [dateofbirth]     DATE           NULL,
    [createddateutc]  DATETIME2 (3)  NULL,
    [modifieddateutc] DATETIME2 (3)  NULL
);
GO

ALTER TABLE [fps].[patient]
    ADD CONSTRAINT [pk_fv_patient] PRIMARY KEY CLUSTERED ([patientid] ASC);
GO

