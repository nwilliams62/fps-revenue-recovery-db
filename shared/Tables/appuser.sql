CREATE TABLE [shared].[appuser] (
    [appuserid]       INT            IDENTITY (1, 1) NOT NULL,
    [entraobjectid]   VARCHAR (64)   NOT NULL,
    [displayname]     NVARCHAR (200) NOT NULL,
    [emailaddress]    NVARCHAR (320) NULL,
    [isactive]        BIT            NOT NULL,
    [rowver]          ROWVERSION     NOT NULL,
    [createddateutc]  DATETIME2 (3)  NULL,
    [modifieddateutc] DATETIME2 (3)  NULL
);
GO

ALTER TABLE [shared].[appuser]
    ADD CONSTRAINT [uq_appuser_entraobjectid] UNIQUE NONCLUSTERED ([entraobjectid] ASC);
GO

ALTER TABLE [shared].[appuser]
    ADD CONSTRAINT [df_appuser_isactive] DEFAULT ((1)) FOR [isactive];
GO

ALTER TABLE [shared].[appuser]
    ADD CONSTRAINT [pk_appuser] PRIMARY KEY CLUSTERED ([appuserid] ASC);
GO

