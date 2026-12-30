CREATE TABLE [shared].[carriergroup] (
    [carriergroupid]   BIGINT         IDENTITY (1, 1) NOT NULL,
    [carriergroupcode] VARCHAR (20)   NOT NULL,
    [carriergroupname] NVARCHAR (200) NULL,
    [isactive]         BIT            NOT NULL,
    CONSTRAINT [pk_carriergroup] PRIMARY KEY CLUSTERED ([carriergroupid] ASC)
);
GO

