CREATE TABLE [dbo].[Employees]
(
    [Id] INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,

    [FinalApprovalDate] DATETIMEOFFSET(7) NULL, -- 최종 승인 날짜

    -- Azunt.EmployeeManagement: runtime schema
    [Active] BIT NULL CONSTRAINT [DF_Employees_Active] DEFAULT ((1)),
    [CreatedAt] DATETIMEOFFSET(7) NULL CONSTRAINT [DF_Employees_CreatedAt] DEFAULT (SYSDATETIMEOFFSET()),
    [CreatedBy] NVARCHAR(255) NULL,
    [Name] NVARCHAR(MAX) NULL,
    [FirstName] NVARCHAR(255) NULL,
    [LastName] NVARCHAR(255) NULL,
    [Created] DATETIMEOFFSET(7) NULL CONSTRAINT [DF_Employees_Created] DEFAULT (GETDATE()),
    [Email] NVARCHAR(254) NULL,
    [LicenseNumberSort] BIGINT NULL
);
GO

CREATE NONCLUSTERED INDEX [IX_Employees_LicenseNumberSort]
    ON [dbo].[Employees] ([LicenseNumberSort] ASC, [Id] ASC);
GO
