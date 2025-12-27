/* ================================
   DATABASE
================================ */
IF DB_ID('Schooldb') IS NOT NULL
    DROP DATABASE Schooldb;
GO

CREATE DATABASE Schooldb;
GO

		USE Schooldb;
		GO


/* ================================
   LOGIN TABLE
================================ */

CREATE TABLE Users(
    UserId INT IDENTITY(1,1) PRIMARY KEY,
	Username nvarchar(50),
	Password nvarchar(200),
	Roleid int,
	CONSTRAINT fk_roleID foreign key (Roleid) references roles (roleid)
);



create table roles(
    RoleId INT IDENTITY(1,1) PRIMARY KEY,
	RoleName nvarchar(50)
);

insert into roles(RoleId,RoleName)
values('1', 'Admin'), ('2', 'Faculty_Member')

select * from Users
select * from roles

DROP table Users

SET IDENTITY_INSERT dbo.roles ON;




CREATE TABLE log_in (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL,
    Password NVARCHAR(50) NOT NULL
);
GO

INSERT INTO Users(Username, Password, Roleid)
VALUES ('admin', 'admin123#', 1)
GO


/* ================================
   REGISTER TABLE
================================ */
CREATE TABLE register (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(200) NOT NULL,
    Password NVARCHAR(200) NOT NULL
);
GO


/* ================================
   DEPARTMENT TABLE
================================ */
CREATE TABLE tblDepartment (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL
);
GO


DROP TABLE tblDepartment




INSERT INTO tblDepartment (DepartmentName)
VALUES
('CCE'),
('CBA'),
('CTE'),
('CCJE'),
('CHS'),
('CAS'),
('CHE'),
('CE');
GO

CREATE TABLE tblProgram (
    ProgramID INT IDENTITY(1,1) PRIMARY KEY,
    ProgramName NVARCHAR(50) NOT NULL,
	DepartmentID int,
	CONSTRAINT fk_departmentID foreign key (DepartmentID) references tblDepartment (DepartmentID)
);
GO




INSERT INTO tblProgram (ProgramName, DepartmentID)
VALUES
('BSIT', 1), 
('BSCS', 1), 
('ACT', 1), 
('BSBA', 2), 
('BSA', 2),  
('BSMA', 2),  
('BEEd', 3),  
('BSEd', 3),  
('BS Criminology', 4), 
('BSN', 5), 
('BS Midwifery', 5), 
('AB English', 6), 
('AB Political Science', 6), 
('BS Psychology', 6), 
('BSHM' , 7), 
('BSCE', 8) 
GO








/* ================================
   SUBJECT TABLE
================================ */
CREATE TABLE tblsubject (
    subjectId INT IDENTITY(1,1) PRIMARY KEY,
    Code INT NOT NULL,
    Title NVARCHAR(50) NOT NULL,
    LectureUnits INT NOT NULL,
    LaboratoryUnits INT NOT NULL,
	ProgramID INT NOT NULL,
    CONSTRAINT FK_tblsubject_Program
        FOREIGN KEY (ProgramID)
        REFERENCES tblProgram (ProgramID)
);
GO



INSERT INTO tblsubject(Code, Title, LectureUnits, LaboratoryUnits, ProgramID)
VALUES
(105, 'Programming', 3, 1, 4);
GO


/* ================================
   SUBJECT OFFERING TABLE
================================ */


CREATE TABLE tblsubjectOffering (
    offeringId INT IDENTITY(1,1) PRIMARY KEY,
    Semester NVARCHAR(50) NOT NULL,
    SchoolYear NVARCHAR(50) NOT NULL,
    subjectId INT NOT NULL,
    CONSTRAINT FK_tblsubjectOffering_Subject
        FOREIGN KEY (subjectId)
        REFERENCES tblsubject (subjectId)
);
GO

INSERT INTO tblsubjectOffering (Semester, SchoolYear, subjectId)
VALUES
('1st Semester', '2024-2025', 1),
('2nd Semester', '2024-2025', 2);
GO


/* ================================
   VERIFY DATA
================================ */
SELECT * FROM log_in;
select * from Users;
SELECT * FROM register;

SELECT * FROM tblProgram;
SELECT * FROM tblDepartment;
SELECT * FROM tblsubject;

SELECT * FROM tblsubjectOffering;
GO