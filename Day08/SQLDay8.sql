USE ITI
--1)

CREATE PROCEDURE StudentPerDepartment
AS
BEGIN 
	SELECT d.Dept_Name , count(s.St_Id)
	FROM  Department d JOIN Student s ON d.Dept_Id = s.Dept_Id
	GROUP BY  d.Dept_Name
	ORDER BY count(s.St_Id)
end

StudentPerDepartment


--2)
USE Company_SD

CREATE PROCEDURE checkNumberOfEmployees
AS
BEGIN
    DECLARE @numberOfEmployees INT;

    SELECT @numberOfEmployees = COUNT(*)
    FROM [Human Resource].Employee e 
        JOIN Works_for wf ON e.SSN = wf.ESSn
        JOIN Project p ON wf.Pno = p.Pnumber
    WHERE p.Pnumber = 100;

    IF @numberOfEmployees >= 3 
    BEGIN
        SELECT 'The number of employees in the project p1 is 3 or more' AS Message;
    END
    ELSE 
    BEGIN
        SELECT 
            'The following employees work for the project p1' AS Message,
            CONCAT(e.Fname,' ',e.Lname) AS FullName
        FROM [Human Resource].Employee e 
            JOIN Works_for wf ON e.SSN = wf.ESSn
            JOIN Project p ON wf.Pno = p.Pnumber
        WHERE p.Pnumber = 100;
    END
END

checkNumberOfEmployees




--3)

alter PROCEDURE ReplaceEmployee @oldEmpID INT ,@newEmpID INT ,@projectNumber INT 
AS 
BEGIN 

    IF   @oldEmpID IN  ( SELECT e.SSN
    FROM Project p JOIN Works_for wf ON p.Pnumber = wf.Pno
    JOIN [Human Resource].Employee e ON wf.ESSn = e.SSN
    WHERE p.Pnumber=@projectNumber)
     BEGIN 
        UPDATE Works_for
        SET essn = @newEmpID 
        WHERE essn=@oldEmpID AND pno = @projectNumber
     END
     ELSE
     BEGIN
     SELECT 'the employee not in this project '
     END
END                                                             512463

ReplaceEmployee  512463,102672,100


--4)
CREATE TABLE auditTable (
    prjectNo INT ,
    userName varchar(50),
    ModifiedDate DATE ,
    Budget_Old money,
    Budget_New MONEY
)
ALTER TABLE Project
ADD Budget money

UPDATE project 
SET budget=10000

CREATE TRIGGER BudgetAltered 
ON Project
AFTER UPDATE
AS

    DECLARE @OldBudget MONEY ,@NewBudget MONEY,@projectNumber INT 
    IF update(budget)
    BEGIN 
        SELECT @OldBudget=budget , @projectNumber=Pnumber FROM DELETED 
        SELECT @NewBudget=budget FROM INSERTED

        INSERT INTO auditTable VALUES (
        @projectNumber,SUSER_NAME(),GETDATE(),@OldBudget,@NewBudget )
    END

    
UPDATE Project
SET Budget=3000
WHERE  Pnumber=100

SELECT * FROM auditTable 

--5)

USE ITI 

alter TRIGGER PreventInsertion
ON Department
INSTEAD OF INSERT
AS 
    SELECT 'Sorry You Cant Insert New Recored'

INSERT INTO Department (Dept_Id,Dept_Manager) VALUES
(3333,222)


--6)
USE Company_SD

alter TRIGGER PreventInsertions
ON [Human Resource].Employee
AFTER INSERT
AS   
    DECLARE @ESSN int
    IF  dateName(month,getdate()) = 'march'
    BEGIN 
        SELECT @ESSN=ssn FROM INSERTED

        DELETE FROM [Human Resource].Employee
        WHERE ssn = @ESSN
    END


create TRIGGER PreventInsertionss
ON [Human Resource].Employee
AFTER INSERT
AS   
    DECLARE @ESSN int
    IF  dateName(month,getdate()) = 'February'
    BEGIN 
        SELECT @ESSN=ssn FROM INSERTED

        DELETE FROM [Human Resource].Employee
        WHERE ssn = @ESSN
    END



INSERT INTO [Human Resource].Employee VALUES 
('test','test',2134213,GETDATE(),'testing','m',4444,NULL,NULL)


--7)
USE ITI
CREATE TABLE studentAudit
(
serverUserName varchar(50),
modificationDate Date,
Note varchar(100)
)

alter TRIGGER InsertStudent
on student
AFTER INSERT
AS 
    DECLARE @username varchar(100),@rowKey INT
    
    SELECT @username=concat(st_fname,' ',st_lname) ,@rowkey=st_id FROM INSERTED

    INSERT INTO studentAudit VALUES (SUSER_NAME(),GETDATE(),
    concat(@username,'Insert New Row with ',@rowKey,' in Student Table') )

INSERT INTO student VALUES(
23332222,'ahmeds','belal','test',33,NULL,NULL)

SELECT * FROM studentAudit


--8)
CREATE TRIGGER PreventDelete
ON student
INSTEAD OF DELETE
AS
              DECLARE @rowKey INT
              SELECT @rowkey=st_id FROM DELETED
        INSERT INTO studentAudit VALUES (SUSER_NAME(),GETDATE(),
    concat(SUSER_NAME(),'this user try to delete student with key value ',@rowKey) )

DELETE FROM student 
WHERE st_id=23332222
