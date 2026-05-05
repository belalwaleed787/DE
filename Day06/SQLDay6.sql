--1)
USE  AdventureWorks2012

SELECT SalesOrderID, ShipDate from sales.SalesOrderHeader 
WHERE OrderDate BETWEEN '7/28/2002' and '7/29/2014'

--2)
SELECT ProductID,Name FROM Production.Product  
WHERE StandardCost <= 110

--3)
SELECT ProductID,Name FROM Production.Product
WHERE Weight IS NULL

--4)
SELECT * FROM Production.Product
WHERE Color IN ('silver','black','red')

--5)
SELECT * FROM Production.Product
WHERE Name LIKE 'b%'

--6)
UPDATE Production.ProductDescription 
SET Description = 'Chromoly steel_High of defects' 
WHERE ProductDescriptionID = 3 

SELECT * FROM Production.ProductDescription
WHERE Description LIKE '%[_]%'


--7)
SELECT orderDate,sum(totalDue) AS 'TotalDue' FROM  Sales.SalesOrderHeader
WHERE OrderDate BETWEEN '7/1/2001' and '7/31/2014'
GROUP BY orderDate
ORDER BY  sum(totalDue)

--8)
SELECT DISTINCT HireDate  FROM HumanResources.Employee
ORDER BY HireDate

--9)
SELECT avg( DISTINCT ListPrice) FROM Production.Product 


--10)
SELECT concat('The ',Name,' is only!' ,	ListPrice) FROM  Production.Product
WHERE ListPrice BETWEEN 100 AND 120
ORDER BY ListPrice

--11)


--12)



----------------------------------------------------------------------------------
--part2

--1)
alter FUNCTION getMonth(@inputYear date)
RETURNS varchar(10)
	BEGIN
		 RETURN DATENAME(month,@inputYear)
	END


SELECT dbo.getMonth('2002/03/30')

DECLARE @x INT =1
DECLARE @y INT =2
SELECT  @x-@y
--2)
alter FUNCTION getNumberOfDiff(@numberOne INT ,@numberTwo int)
RETURNs @diffTable table (Number varchar(50) )
AS 
	BEGIN 
		WHILE @numberone-@numberTwo!=-1
			BEGIN
			IF @numberone>@numberTwo
			BEGIN
				INSERT INTO @diffTable values
				('Please enter number one smaller than number two')
				BREAK
			end
				SET @numberOne+=1
				INSERT INTO @diffTable
				SELECT @numberOne
			END
	 RETURN
	end

SELECT *FROM dbo.getNumberOfDiff(-2 ,1)

USE ITI
--3)
alter FUNCTION StudentNameWithDepartment(@ID int)
RETURNS @StudentNameWithDepartment TABLE (depName varchar(20),fname varchar(20),lname varchar(20))
	AS 
		BEGIN
			INSERT INTO @StudentNameWithDepartment
			SELECT d.dept_Name,s.st_fname,s.st_lname
			FROM student s LEFT JOIN Department d
			ON s.dept_id=d.dept_id
			WHERE st_id=@ID
		RETURN
		end

DECLARE @IDs INT = 1
SELECT concat(fname,' ',lname) , depname FROM dbo.StudentNameWithDepartment(@IDs)

--4)
alter FUNCTION DisplayIfNameNull(@ID int)
RETURNS varchar(50)
	BEGIN 
	IF EXISTS (SELECT st_fname,st_lname FROM student
	WHERE st_fname IS NULL AND st_lname IS NULL AND st_id=@id)
		RETURN 'First name &  last name are null'
	ELSE IF EXISTS (SELECT st_fname,st_lname FROM student
	WHERE  st_fname IS NULL	AND st_id=@id)
		RETURN 'First name is null'
	ELSE IF EXISTS (SELECT st_fname,st_lname FROM student
	WHERE  st_lname IS NULL	AND st_id=@id)
		RETURN 'last name is null'
	RETURN 'First name & last name are not null'
	END


DECLARE @IDs INT = 1
SELECT  dbo.DisplayIfNameNull(@IDs)

--5)
alter FUNCTION  ManagerDetails(@managerID INT)
RETURNS varchar(100)
	BEGIN 
		DECLARE @deptName varchar(30),@managerName varchar(30),@hiredate DATE
		SELECT @deptName=d.dept_name,@managerName=i.ins_name,@hiredate=d.manager_hiredate
		FROM Department d JOIN instructor i ON  d.dept_manager=i.ins_id
		WHERE d.dept_manager=@managerID
		IF @deptName  IS NULL OR @managerName IS NULL  OR @hiredate IS NULL 
			RETURN 'Please enter vlidate managerID'
		RETURN concat('the manager name is ',@managerName,' and he is manager for department ',@deptName,' and his hiring date is ',@hiredate)
	END

DECLARE @IDs INT =3 
SELECT dbo.ManagerDetails(@IDs)


--6)

alter FUNCTION  CheckNamevalid(@type varchar(50))
RETURNS @studentName table(studentName varchar(100))
AS BEGIN
	if @type NOT in ('first Name','last name','full name')
		BEGIN
		SET @type='full name'
		END
	IF @type ='first Name'
		BEGIN
		INSERT INTO @studentName
		SELECT isNULL(st_fname,'there is no name') from student 
		END
	ELSE IF @type = 'last name'
		BEGIN
		INSERT INTO @studentName
		SELECT isNULL(st_lname,'there is no name') from student 
		END
	ELSE IF @type ='full name'
		BEGIN
		INSERT INTO @studentName
		SELECT isNULL(concat(st_fname,' ',st_lname),'there is no name') from student 
		END
	RETURN
	END


DECLARE @chooseType VARCHAR (50)='first name'
SELECT *FROM dbo.CheckNamevalid(@chooseType)




		




