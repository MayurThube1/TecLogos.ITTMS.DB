Use TeclogosITTMS;
GO

-- Employees
ALTER TABLE Employees ADD CONSTRAINT FK_Employees_Department  FOREIGN KEY (DepartmentID)  REFERENCES Departments(ID);
ALTER TABLE Employees ADD CONSTRAINT FK_Employees_Designation FOREIGN KEY (DesignationID) REFERENCES Designations(ID);
ALTER TABLE Employees ADD CONSTRAINT FK_Employees_Gender      FOREIGN KEY (GenderID)      REFERENCES Gender(ID);
ALTER TABLE Employees ADD CONSTRAINT FK_Employees_Manager     FOREIGN KEY (ManagerID)     REFERENCES Employees(ID);

-- RBAC
ALTER TABLE RolePermissions ADD CONSTRAINT FK_RolePermissions_Role       FOREIGN KEY (RoleID)       REFERENCES [Role](ID);
ALTER TABLE RolePermissions ADD CONSTRAINT FK_RolePermissions_Permission  FOREIGN KEY (PermissionID) REFERENCES Permissions(ID);
ALTER TABLE EmployeeRoles   ADD CONSTRAINT FK_EmployeeRoles_Employee      FOREIGN KEY (EmployeeID)   REFERENCES Employees(ID);
ALTER TABLE EmployeeRoles   ADD CONSTRAINT FK_EmployeeRoles_Role          FOREIGN KEY (RoleID)       REFERENCES [Role](ID);

-- Tickets
ALTER TABLE Ticket_Comments       ADD CONSTRAINT FK_Comments_Ticket       FOREIGN KEY (TicketID)   REFERENCES Ticket_Request(Id);
ALTER TABLE Ticket_Attachments    ADD CONSTRAINT FK_Attachments_Ticket    FOREIGN KEY (TicketID)   REFERENCES Ticket_Request(Id);
ALTER TABLE Ticket_Assignment_Log ADD CONSTRAINT FK_AssignLog_Ticket      FOREIGN KEY (TicketID)   REFERENCES Ticket_Request(Id);
ALTER TABLE Ticket_Feedback       ADD CONSTRAINT FK_Feedback_Ticket       FOREIGN KEY (TicketID)   REFERENCES Ticket_Request(Id);
ALTER TABLE Ticket_SLA_Tracking   ADD CONSTRAINT FK_SLATracking_Ticket    FOREIGN KEY (TicketId)   REFERENCES Ticket_Request(Id);
ALTER TABLE Ticket_SLA_Tracking   ADD CONSTRAINT FK_SLATracking_SLA       FOREIGN KEY (SLAId)      REFERENCES SLAMANAGEMENT(Id);
ALTER TABLE SLA_Breach_Log        ADD CONSTRAINT FK_BreachLog_Ticket      FOREIGN KEY (TicketId)   REFERENCES Ticket_Request(Id);
ALTER TABLE SLA_Notification_Log  ADD CONSTRAINT FK_SLANotif_Ticket       FOREIGN KEY (TicketId)   REFERENCES Ticket_Request(Id);
ALTER TABLE SLA_Notification_Log  ADD CONSTRAINT FK_SLANotif_SLA          FOREIGN KEY (SLAId)      REFERENCES SLAMANAGEMENT(Id);

-- Assets
ALTER TABLE Asset_Allocation  ADD CONSTRAINT FK_Allocation_Asset     FOREIGN KEY (AssetId)    REFERENCES Asset_Master(AssetId);
ALTER TABLE Asset_Allocation  ADD CONSTRAINT FK_Allocation_Employee   FOREIGN KEY (EmployeeId) REFERENCES Employees(ID);
ALTER TABLE Asset_Maintenance ADD CONSTRAINT FK_Maintenance_Asset     FOREIGN KEY (AssetId)    REFERENCES Asset_Master(AssetId);
ALTER TABLE Asset_History     ADD CONSTRAINT FK_AssetHistory_Asset    FOREIGN KEY (AssetId)    REFERENCES Asset_Master(AssetId);
ALTER TABLE Asset_History     ADD CONSTRAINT FK_AssetHistory_ActionBy FOREIGN KEY (ActionBy)   REFERENCES Employees(ID);
ALTER TABLE Asset_Master      ADD CONSTRAINT FK_AssetMaster_Employee  FOREIGN KEY (AssignedToEmployeeId) REFERENCES Employees(ID);

-- SLA Escalation
ALTER TABLE Escalation_Matrix ADD CONSTRAINT FK_Escalation_SLA        FOREIGN KEY (SLAID)                REFERENCES SLAMANAGEMENT(Id);
ALTER TABLE Escalation_Matrix ADD CONSTRAINT FK_Escalation_Employee   FOREIGN KEY (EscalateToEmployeeID) REFERENCES Employees(ID);
ALTER TABLE Escalation_Matrix ADD CONSTRAINT FK_Escalation_Role       FOREIGN KEY (EscalateToRoleID)     REFERENCES [Role](ID);

-- KnowledgeBase
ALTER TABLE KnowledgeBase_Portal ADD CONSTRAINT FK_KB_Category FOREIGN KEY (CategoryID) REFERENCES Categories(ID);
ALTER TABLE KnowledgeBase_Portal ADD CONSTRAINT FK_KB_Author   FOREIGN KEY (AuthorID)   REFERENCES Employees(ID);

-- Categories self-reference
ALTER TABLE Categories ADD CONSTRAINT FK_Categories_Parent FOREIGN KEY (ParentID) REFERENCES Categories(ID);

-- Designations
ALTER TABLE Designations ADD CONSTRAINT FK_Designations_Department FOREIGN KEY (DepartmentID) REFERENCES Departments(ID);

-- Ticket_Request
ALTER TABLE Ticket_Request ADD CONSTRAINT FK_TicketRequest_Employee  
    FOREIGN KEY (EmployeeId)  REFERENCES Employees(ID);
ALTER TABLE Ticket_Request ADD CONSTRAINT FK_TicketRequest_AssignedTo 
    FOREIGN KEY (AssignedTo)  REFERENCES Employees(ID);

-- Asset_Request
ALTER TABLE Asset_Request ADD CONSTRAINT FK_AssetRequest_Employee  
    FOREIGN KEY (EmployeeId)  REFERENCES Employees(ID);
ALTER TABLE Asset_Request ADD CONSTRAINT FK_AssetRequest_ApprovedBy 
    FOREIGN KEY (ApprovedBy)  REFERENCES Employees(ID);

-- Notification_Log
ALTER TABLE Notification_Log ADD CONSTRAINT FK_NotifLog_Ticket       
    FOREIGN KEY (TicketId)       REFERENCES Ticket_Request(Id);
ALTER TABLE Notification_Log ADD CONSTRAINT FK_NotifLog_AssetRequest  
    FOREIGN KEY (AssetRequestId) REFERENCES Asset_Request(AssetRequestId);
ALTER TABLE Notification_Log ADD CONSTRAINT FK_NotifLog_User          
    FOREIGN KEY (UserId)         REFERENCES Employees(ID);

-- Teams_Notification_Log
ALTER TABLE Teams_Notification_Log ADD CONSTRAINT FK_TeamsLog_Ticket       
    FOREIGN KEY (TicketId)       REFERENCES Ticket_Request(Id);
ALTER TABLE Teams_Notification_Log ADD CONSTRAINT FK_TeamsLog_AssetRequest  
    FOREIGN KEY (AssetRequestId) REFERENCES Asset_Request(AssetRequestId);

-- Ticket_Comments
ALTER TABLE Ticket_Comments ADD CONSTRAINT FK_Comments_CommentedBy   
    FOREIGN KEY (CommentedByID)  REFERENCES Employees(ID);

-- Ticket_Attachments
ALTER TABLE Ticket_Attachments ADD CONSTRAINT FK_Attachments_UploadedBy 
    FOREIGN KEY (UploadedByID)   REFERENCES Employees(ID);

-- Ticket_Assignment_Log
ALTER TABLE Ticket_Assignment_Log ADD CONSTRAINT FK_AssignLog_AssignedTo  
    FOREIGN KEY (AssignedToID)   REFERENCES Employees(ID);
ALTER TABLE Ticket_Assignment_Log ADD CONSTRAINT FK_AssignLog_AssignedBy  
    FOREIGN KEY (AssignedByID)   REFERENCES Employees(ID);

-- Ticket_Feedback
ALTER TABLE Ticket_Feedback ADD CONSTRAINT FK_Feedback_SubmittedBy    
    FOREIGN KEY (SubmittedByID)  REFERENCES Employees(ID);

-- Departments self-reference (DepartmentHead is an Employee)
ALTER TABLE Departments ADD CONSTRAINT FK_Departments_Head            
    FOREIGN KEY (DepartmentHeadID) REFERENCES Employees(ID);

ALTER TABLE [Authentication] ADD CONSTRAINT FK_Authentication_Employee 
    FOREIGN KEY (EmployeeID) REFERENCES Employees(ID);