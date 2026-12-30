CREATE TABLE [shared].[carrier] (
    [carrierid]      BIGINT         IDENTITY (1, 1) NOT NULL,
    [carriergroupid] BIGINT         NOT NULL,
    [carriercode]    VARCHAR (20)   NOT NULL,
    [carriername]    NVARCHAR (200) NULL,
    [isactive]       BIT            NOT NULL,
    CONSTRAINT [pk_carrier] PRIMARY KEY CLUSTERED ([carrierid] ASC),
    CONSTRAINT [fk_carrier_carriergroup] FOREIGN KEY ([carriergroupid]) REFERENCES [shared].[carriergroup] ([carriergroupid])
);
GO

