CREATE TABLE [fps].[closurereason] (
    [closurereasonid]   INT            IDENTITY (1, 1) NOT NULL,
    [reasoncode]        VARCHAR (50)   NOT NULL,
    [reasontext]        NVARCHAR (400) NOT NULL,
    [issystemprotected] BIT            CONSTRAINT [df_closurereason_systemprotected] DEFAULT ((0)) NOT NULL,
    [isactive]          BIT            CONSTRAINT [df_closurereason_isactive] DEFAULT ((1)) NOT NULL,
    [requirescomment]   BIT            CONSTRAINT [df_closurereason_requirescomment] DEFAULT ((0)) NOT NULL,
    [displayorder]      INT            NULL,
    [rowver]            ROWVERSION     NOT NULL,
    [createddateutc]    DATETIME2 (3)  NULL,
    [modifieddateutc]   DATETIME2 (3)  NULL,
    [modifiedbyuserid]  INT            NULL,
    CONSTRAINT [pk_closurereason] PRIMARY KEY CLUSTERED ([closurereasonid] ASC),
    CONSTRAINT [fk_closurereason_modifiedby] FOREIGN KEY ([modifiedbyuserid]) REFERENCES [shared].[appuser] ([appuserid]),
    CONSTRAINT [uq_closurereason_code] UNIQUE NONCLUSTERED ([reasoncode] ASC)
);
GO

