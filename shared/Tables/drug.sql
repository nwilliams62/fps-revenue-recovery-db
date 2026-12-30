CREATE TABLE [shared].[drug] (
    [drugid]          BIGINT          IDENTITY (1, 1) NOT NULL,
    [ndc]             VARCHAR (20)    NULL,
    [drugdescription] NVARCHAR (500)  NULL,
    [brandgeneric]    VARCHAR (20)    NULL,
    [awpperunit]      DECIMAL (19, 6) NULL,
    [wacperunit]      DECIMAL (19, 6) NULL,
    [awppercent]      DECIMAL (12, 8) NULL,
    [percentoffawp]   DECIMAL (12, 8) NULL,
    [lastawpupdate]   DATE            NULL,
    [isactive]        BIT             NOT NULL,
    [createddateutc]  DATETIME2 (3)   NULL,
    CONSTRAINT [pk_drug] PRIMARY KEY CLUSTERED ([drugid] ASC)
);
GO

