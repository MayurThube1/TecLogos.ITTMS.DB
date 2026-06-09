USE [master];
GO

-- Force disconnect all users connected to the target DB
ALTER DATABASE TeclogosITTMS SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

-- Drop the database
DROP DATABASE IF EXISTS TeclogosITTMS;
GO

-- Recreate the database
CREATE DATABASE TeclogosITTMS;

ALTER DATABASE TeclogosITTMS 
MODIFY FILE (
    NAME = 'TeclogosITTMS',
    SIZE = 512MB                
);

ALTER DATABASE TeclogosITTMS 
MODIFY FILE (
    NAME = 'TeclogosITTMS_log',
    SIZE = 256MB                  
);
GO
USE TeclogosITTMS;
GO

CREATE TABLE Employees (

	[ID]UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

	[FirstName]    NVARCHAR(100) NULL,

	[MiddleName]    NVARCHAR(100) NULL,

	[LastName] NVARCHAR(50) NULL,

	[DateOfBirth] DATE NULL,

	[Email] NVARCHAR(100) NULL,

	[JoiningDate] DATE NULL,

	[DepartmentID] UNIQUEIDENTIFIER NULL,

	[DesignationID] UNIQUEIDENTIFIER NULL,

	[ManagerID] UNIQUEIDENTIFIER NULL,

	[MobileNumber] NVARCHAR(15) NULL,

	[phoneNumber] NVARCHAR(15) NULL,

	[GenderID] UNIQUEIDENTIFIER NULL,

 
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );

GO
 
 
CREATE TABLE TicketsWorkflow (

	[ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketNumber] NVARCHAR(50) UNIQUE,

    [Title] NVARCHAR(200) NOT NULL,

    [Description] NVARCHAR(MAX),

	[Status] NVARCHAR(50) NULL,

 
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO
 
CREATE TABLE SLAMANAGEMENT (

   [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [SLAName] VARCHAR(100),

    [Priority] VARCHAR(50),

    [ResponseTimeMinutes] INT,

    [ResolutionTimeMinutes] INT,

    [EscalationTimeMinutes] INT,

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
	GO

CREATE TABLE Ticket_SLA_Tracking(
 
    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketId] UNIQUEIDENTIFIER,

    [SLAId] UNIQUEIDENTIFIER,

    [ResponseDueDate] DATETIME,

    [ResolutionDueDate] DATETIME,

    [FirstResponseDate] DATETIME NULL,

    [ResolvedDate]DATETIME NULL,

    [ResponseStatus] VARCHAR(50),

    [ResolutionStatus] VARCHAR(50),

    [IsResponseBreached] BIT DEFAULT 0,

    [IsResolutionBreached] BIT DEFAULT 0,


    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO
 
CREATE TABLE SLA_Breach_Log

(

    [BreachId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketId] UNIQUEIDENTIFIER NULL,

    [BreachType] VARCHAR(50),

    [BreachDate] DATETIME,

    [Remarks] VARCHAR(500),


    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );

GO
 
CREATE TABLE SLA_Notification_Log

(

    [NotificationId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketId] UNIQUEIDENTIFIER,

    [SLAId] UNIQUEIDENTIFIER,

    [NotificationType] VARCHAR(50),

    [SentTo] VARCHAR(100),

    [SentDate] DATETIME,

    [Status] VARCHAR(50),

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

);
 
GO
 
CREATE TABLE Asset_Master

(

    [AssetId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [AssetCode] VARCHAR(50) UNIQUE,

    [AssetName] VARCHAR(100),

    [AssetType] VARCHAR(50),

    [Brand] VARCHAR(100),

    [ModelNo] VARCHAR(100),

    [SerialNumber] VARCHAR(100),

    [PurchaseDate] DATE,

    [PurchaseCost] DECIMAL(18,2),

    [VendorName] VARCHAR(200),

    [InvoiceNumber] VARCHAR(100),

    [WarrantyStartDate] DATE,

    [WarrantyEndDate] DATE,

    [AssetStatus] VARCHAR(50),

    [Location] VARCHAR(100),

    [Department] VARCHAR(100),

    [AssignedToEmployeeId] UNIQUEIDENTIFIER NULL,

    [Remarks] VARCHAR(500),
 


    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

);

GO
 
CREATE TABLE Asset_Allocation

(

    [Id]  UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [AssetId] UNIQUEIDENTIFIER NOT NULL,

    [EmployeeId] UNIQUEIDENTIFIER NULL,

    [AllocatedDate] DATETIME,

    [ExpectedReturnDate] DATETIME NULL,

    [ReturnedDate] DATETIME NULL,

    [AllocationStatus] VARCHAR(50),

    [Remarks] VARCHAR(500),
 


    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
 
GO
 
 
CREATE TABLE Asset_Maintenance

(

    [Id] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [AssetId] UNIQUEIDENTIFIER NOT NULL,

    [IssueDescription] VARCHAR(500),

    [VendorName] VARCHAR(200),

    [MaintenanceCost] DECIMAL(18,2),

    [MaintenanceDate] DATETIME,

    [Status] VARCHAR(50),

    [Remarks] VARCHAR(500),

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO
 
CREATE TABLE Asset_History

(

    [HistoryId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [AssetId]  UNIQUEIDENTIFIER,

    [ActionType] VARCHAR(100),

    [OldStatus] VARCHAR(50),

    [NewStatus] VARCHAR(50),

    [ActionBy] UNIQUEIDENTIFIER,

    [ActionDate] DATETIME DEFAULT GETDATE(),

    [Remarks] VARCHAR(500),
 


    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

   );
 
GO

CREATE TABLE Ticket_Request

(

    [Id]  UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [Number] VARCHAR(50) UNIQUE,

    [RequestType] VARCHAR(50), -- Ticket / Asset Request

    [EmployeeId] UNIQUEIDENTIFIER,

    [EmployeeName] VARCHAR(100),

    [Department] VARCHAR(100),

    [Location]  VARCHAR(100),

    [ContactNumber] VARCHAR(20),

    [EmailId] VARCHAR(100),

    [Category] VARCHAR(100),

    [SubCategory] VARCHAR(100),

    [Priority] VARCHAR(50),

    [Subject] VARCHAR(200),

    [Description] VARCHAR(MAX),

    [AssetType] VARCHAR(100) NULL,

    [Status] VARCHAR(50),

    [AssignedTo] UNIQUEIDENTIFIER NULL,
 


    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO
 
    CREATE TABLE Asset_Request

(

    [AssetRequestId]  UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [RequestNumber] VARCHAR(50) UNIQUE,

    [EmployeeId] UNIQUEIDENTIFIER,

    [AssetType] VARCHAR(100),

    [Quantity] INT DEFAULT 1,

    [RequestReason] VARCHAR(500),

    [ManagerApprovalStatus] VARCHAR(50),

    [ITApprovalStatus] VARCHAR(50),

    [AssetAllocationStatus] VARCHAR(50),

    [ApprovedBy] UNIQUEIDENTIFIER NULL,

    [ApprovedDate] DATETIME NULL,

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );

 
 
GO
 
CREATE TABLE Notification_Master

(

    [NotificationId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [NotificationName] VARCHAR(100),

    [NotificationType] VARCHAR(50),

    [Subject] VARCHAR(200),

    [MessageTemplate] VARCHAR(MAX),

    [CreatedDate] DATETIME DEFAULT GETDATE(),

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

);
 
GO
 
CREATE TABLE Notification_Log

(

    [LogId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketId] UNIQUEIDENTIFIER NULL,

    [AssetRequestId] UNIQUEIDENTIFIER NULL,

    [UserId] UNIQUEIDENTIFIER,

    [NotificationType] VARCHAR(50),

    [RecipientEmail] VARCHAR(200),

    [RecipientMobile] VARCHAR(20),

    [Subject] VARCHAR(200),

    [MessageBody] VARCHAR(MAX),

    [SentDate] DATETIME,

    [DeliveryStatus] VARCHAR(50),

    [ErrorMessage] VARCHAR(500) NULL,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO
 
CREATE TABLE Email_Configuration

(

    [ConfigId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [SMTPServer] VARCHAR(200),

    [SMTPPort]INT,

    [EmailAddress] VARCHAR(200),

    [EmailPassword] VARCHAR(500),

    [EnableSSL] BIT,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

);
 
GO
 
CREATE TABLE Teams_Notification_Log

(

    [TeamsLogId] UNIQUEIDENTIFIER PRIMARY KEY,

    [TicketId] UNIQUEIDENTIFIER NULL,

    [AssetRequestId] UNIQUEIDENTIFIER NULL,

    [TeamsUserId] UNIQUEIDENTIFIER,

    [MessageText] VARCHAR(MAX),

    [SentDate] DATETIME,

    [Status] VARCHAR(50),
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO
 
CREATE TABLE Search_Filter_History

(

    [SearchId] INT IDENTITY(1,1) PRIMARY KEY,

    [TicketNumber] VARCHAR(50) NULL,

    [EmployeeName] VARCHAR(100) NULL,

    [EmployeeId] UNIQUEIDENTIFIER NULL,

    [Department] VARCHAR(100) NULL,

    [Category] VARCHAR(100) NULL,

    [AssetType] VARCHAR(100) NULL,

    [Status] VARCHAR(50) NULL,

    [Priority] VARCHAR(50) NULL,

    [AssigneeId] UNIQUEIDENTIFIER NULL,

    [SLAStatus] VARCHAR(50) NULL,

    [Location] VARCHAR(100) NULL,

    [FromDate] DATETIME NULL,

    [ToDate] DATETIME NULL,

    [SearchDate] DATETIME DEFAULT GETDATE(),
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
GO

   CREATE TABLE Reporting_Module

   (

    [ReportId] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [ReportName] VARCHAR(100),

    [ReportType] VARCHAR(50),
 
    

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );

   GO 

   CREATE TABLE Departments (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [Code] NVARCHAR(20) UNIQUE NOT NULL,

    [DepartmentName] NVARCHAR(100) NOT NULL,

    [DepartmentDescription] NVARCHAR(500) NULL,

    [DepartmentHeadID] UNIQUEIDENTIFIER NULL,

    [Location] NVARCHAR(100) NULL,
 
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );
 
 
    GO
 
    CREATE TABLE Designations (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [Name] NVARCHAR(100) NOT NULL,

    [Code] NVARCHAR(20) NULL,

    [DesignationDescription] NVARCHAR(500) NULL,

    [DepartmentID] UNIQUEIDENTIFIER NULL,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL,

  );

    GO
 
 
    CREATE TABLE Gender(
 
    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [Name] NVARCHAR(50) NOT NULL,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL

  );
 
    GO
 
    CREATE TABLE [Role] (
 
    [ID]            UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [Name]          NVARCHAR(50) NOT NULL,

    [Description]   NVARCHAR(200) NULL,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL

);
 
GO      
 
    CREATE TABLE Permissions (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),  

    [Name] NVARCHAR(100) NOT NULL,

    [Module] NVARCHAR(100) NOT NULL,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL

);

Go

CREATE TABLE RolePermissions (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [RoleID] UNIQUEIDENTIFIER,

    [PermissionID] UNIQUEIDENTIFIER,

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL

);

GO
 
CREATE TABLE EmployeeRoles (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [EmployeeID] UNIQUEIDENTIFIER,

    [RoleID] UNIQUEIDENTIFIER,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL

);
 
GO
 
CREATE TABLE Ticket_Comments (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketID] UNIQUEIDENTIFIER,

    [CommentType] NVARCHAR(50), -- 'WorkNote' | 'UserComment' | 'Resolution'

    [CommentText] NVARCHAR(MAX),

    [CommentedByID] UNIQUEIDENTIFIER,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL

);
 
GO 

CREATE TABLE Ticket_Attachments (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketID] UNIQUEIDENTIFIER,

    [FileName] NVARCHAR(255),

    [FilePath] NVARCHAR(500),

    [FileSize] BIGINT,

    [UploadedByID] UNIQUEIDENTIFIER,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL
 
);
 
GO 

CREATE TABLE Ticket_Assignment_Log (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketID] UNIQUEIDENTIFIER,

    [AssignedToID] UNIQUEIDENTIFIER,

    [AssignedByID] UNIQUEIDENTIFIER,

    [AssignedAt] DATETIME2,

    [Remarks] NVARCHAR(500),
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL
 
);

GO  

CREATE TABLE Ticket_Feedback (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [TicketID] UNIQUEIDENTIFIER,

    [Rating] TINYINT, -- 1-5

    [Comments] NVARCHAR(500),

    [SubmittedByID] UNIQUEIDENTIFIER,
 
    

    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL
 
);

GO
 
 
CREATE TABLE KnowledgeBase_Portal (

    [ID] UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [Title] NVARCHAR(200),

    [CategoryID] UNIQUEIDENTIFIER,

    [ArticleType] NVARCHAR(50), -- FAQ | Guide | SOP | Troubleshooting

    [Content] NVARCHAR(MAX),

    [Tags] NVARCHAR(500),

    [ViewCount] INT DEFAULT 0,

    [AuthorID] UNIQUEIDENTIFIER,
 
    [Version]       INT NOT NULL DEFAULT 0,

    [IsActive]      BIT NOT NULL DEFAULT 1,

    [IsDeleted]     BIT NOT NULL DEFAULT 0,

    [Created]       DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]   UNIQUEIDENTIFIER NOT NULL,

    [Modified]      DATETIME2 NULL,

    [ModifiedByID]  UNIQUEIDENTIFIER NULL,

    [Deleted]       DATETIME2 NULL,

    [DeletedByID]   UNIQUEIDENTIFIER NULL
 
);

GO
 
CREATE TABLE Categories (

    [ID]          UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    [Name]        NVARCHAR(100) NOT NULL,

    [ParentID]    UNIQUEIDENTIFIER NULL,         -- NULL = top-level Category, else SubCategory

    [AppliesTo]   NVARCHAR(50) NULL,             -- 'Ticket' | 'Asset' | 'KnowledgeBase'

    [Description] NVARCHAR(500) NULL,
 
    [Version]      INT NOT NULL DEFAULT 0,

    [IsActive]     BIT NOT NULL DEFAULT 1,

    [IsDeleted]    BIT NOT NULL DEFAULT 0,

    [Created]      DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]  UNIQUEIDENTIFIER NOT NULL,

    [Modified]     DATETIME2 NULL,

    [ModifiedByID] UNIQUEIDENTIFIER NULL,

    [Deleted]      DATETIME2 NULL,

    [DeletedByID]  UNIQUEIDENTIFIER NULL

);

GO
 
CREATE TABLE Escalation_Matrix (

    [ID]                    UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    [SLAID]                 UNIQUEIDENTIFIER NOT NULL,   -- FK → SLAMANAGEMENT

    [EscalationLevel]       TINYINT NOT NULL,            -- 1, 2, 3

    [EscalateToEmployeeID]  UNIQUEIDENTIFIER NULL,       -- FK → Employees

    [EscalateToRoleID]      UNIQUEIDENTIFIER NULL,       -- FK → Role

    [TriggerAfterMinutes]   INT NOT NULL,

    [NotificationChannel]   NVARCHAR(50) NULL,           -- 'Email' | 'Teams' | 'SMS'
 
    [Version]      INT NOT NULL DEFAULT 0,

    [IsActive]     BIT NOT NULL DEFAULT 1,

    [IsDeleted]    BIT NOT NULL DEFAULT 0,

    [Created]      DATETIME2 NOT NULL DEFAULT GETUTCDATE(),

    [CreatedByID]  UNIQUEIDENTIFIER NOT NULL,

    [Modified]     DATETIME2 NULL,

    [ModifiedByID] UNIQUEIDENTIFIER NULL,

    [Deleted]      DATETIME2 NULL,

    [DeletedByID]  UNIQUEIDENTIFIER NULL

);
GO

CREATE TABLE dbo.Authentication
(
	ID uniqueidentifier PRIMARY KEY DEFAULT NEWID(),
	EmployeeID uniqueidentifier NOT NULL,
	LoginTime datetime2 NOT NULL,
	LogoutTime datetime2 NULL,
	IPAddress varchar(45) NOT NULL,
	PasswordHash varchar(255) NOT NULL,

	Version int NOT NULL DEFAULT 1,
	IsActive bit NOT NULL DEFAULT 1,
	IsDeleted bit NOT NULL DEFAULT 0,
	Created datetime2 NOT NULL DEFAULT GETDATE(),
	CreatedByID uniqueidentifier NOT NULL,
	Modified datetime2 NULL,
	ModifiedByID uniqueidentifier NULL,
	Deleted datetime2 NULL,
	DeletedByID uniqueidentifier NULL
)
 
 