CREATE TABLE [temp].[test_provider] (
    [providerid]     BIGINT         IDENTITY (1, 1) NOT NULL,
    [npi]            VARCHAR (20)   NOT NULL,
    [providername]   NVARCHAR (200) NULL,
    [isactive]       BIT            NULL,
    [createddateutc] DATETIME2 (3)  NULL
);
GO

ALTER TABLE [temp].[test_provider]
    ADD CONSTRAINT [pk_provider] PRIMARY KEY CLUSTERED ([providerid] ASC);
GO

