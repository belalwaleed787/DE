
--1)


CREATE VIEW displayStudentData (FullName,course)
AS
	SELECT concat(s.st_fname,' ',s.st_lname),c.crs_name
	FROM Student s JOIN Stud_Course sc ON s.St_Id = sc.St_Id
	JOIN Course c ON sc.Crs_Id = c.Crs_Id
	WHERE sc.Grade>=50

SELECT *FROM displayStudentData 



--2)
CREATE VIEW displayManagerNames	(managerName,courseName)
WITH ENCRYPTION
	AS
	SELECT i.Ins_Name,t.Top_Name
	FROM Instructor i JOIN Department d ON i.Ins_Id = d.Dept_Manager
	JOIN Ins_Course ic ON i.Ins_Id = ic.Ins_Id 
	JOIN Course c ON ic.Crs_Id = c.Crs_Id
	JOIN Topic t ON c.Top_Id = t.Top_Id

SELECT * FROM displayManagerNames 


--3)

CREATE VIEW instrcatorDeparment(InstructorName,DepartmentName)
AS
	SELECT i.Ins_Name,d.Dept_Name
	FROM Instructor i JOIN Department d ON i.Dept_Id = d.Dept_Id
	WHERE d.Dept_Name IN ( 'SD' , 'Java')

SELECT * FROM instrcatorDeparment

--4)

ALTER VIEW V1
AS 
	SELECT *
	FROM Student  
	WHERE St_Address IN ('cairo','alex')
	WITH CHECK OPTION

SELECT * FROM V1


--5)
USE Company_SD
USE ITI

ALTER VIEW ProjectEmployees(ProjectName,numberOfEmployees)
AS
	SELECT p.Pname,count(*)
	FROM [Human Resource].Employee e JOIN Works_for wf ON e.SSN = wf.ESSn
	JOIN Project p ON wf.Pno = p.Pnumber
	GROUP BY   p.Pname


SELECT * FROM  ProjectEmployees

--6)

CREATE SCHEMA Company

ALTER SCHEMA company TRANSFER dbo.departments
CREATE SCHEMA [Human Resource]

ALTER SCHEMA [Human Resource] TRANSFER dbo.employee

--7)
USE AdventureWorks2012
CREATE CLUSTERED INDEX HireIndex ON HumanResources.Employee(HireDate) 

--8)
USE ITI
CREATE UNIQUE INDEX ageIndex ON Student(st_age)

--9)
USE Company_SD

DECLARE pointers CURSOR
FOR 
	SELECT salary
	FROM [Human Resource].employee 
FOR UPDATE
DECLARE @salary	 INT 
OPEN pointers
FETCH pointers INTO @salary
WHILE @@fetch_status=0
BEGIN
	IF @salary <3000
	UPDATE [Human Resource].employee
	SET salary*=1.1
	WHERE CURRENT OF pointers

	ELSE IF @salary >=3000
	UPDATE [Human Resource].employee
	SET salary*=1.2
	WHERE CURRENT OF pointers

	FETCH pointers INTO @salary 

END 
close pointers
deallocate pointers
--10)
USE ITI

DECLARE pointer CURSOR
FOR 
	SELECT d.Dept_Name , i.Ins_Name
	FROM Department d JOIN Instructor i ON d.Dept_Manager = i.Ins_Id
FOR read ONLY 
DECLARE	 @deparmentName varchar(5) , @FullName  VARCHAR(50)
OPEN pointer 
FETCH pointer into @deparmentName , @FullName
WHILE @@fetch_status=0
BEGIN
	   SELECT @deparmentName AS DepartmentName ,@FullName AS Fullname
	   FETCH pointer into @deparmentName , @FullName
END 
CLOSE pointer
DEALLOCATE pointer


--11)
DECLARE pointer CURSOR
FOR SELECT St_Fname
FROM Student s
for READ ONLY
DECLARE @empty VARCHAR(8000)=' ',@fname VARCHAR(15)
OPEN pointer 
FETCH pointer INTO @fname
WHILE @@FETCH_STATUS =0
BEGIN
	  
	  set @empty = @empty +isNULL(@fname,'' )+ ',' 
	  FETCH pointer INTO @fname
END 
SELECT @empty
CLOSE pointer
DEALLOCATE pointer



 SELECT 'ahegmd' AS number