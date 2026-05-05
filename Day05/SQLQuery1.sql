USE  ITI

--1)
SELECT count(*)
FROM Student
WHERE st_age IS NOT null

--2)
SELECT DISTINCT Ins_Name 
FROM Instructor

--3)
SELECT s.St_Id AS 'Student ID' , concat(s.St_Fname,' ',s.St_Lname) AS 'Student Full Name',d.Dept_Name AS 'Department name'
FROM Student s JOIN Department d 
ON s.Dept_Id = d.Dept_Id
WHERE 'Student Full Name' IS NOT  NULL

--4)
SELECT i.ins_name , d.Dept_Name
FROM Instructor i LEFT JOIN Department d ON i.Dept_Id = d.Dept_Id

--5)
SELECT concat(s.St_Fname,' ',s.St_Lname) AS 'Student Full Name',c.crs_name,sc.Grade
FROM Student s JOIN Stud_Course sc 
ON s.St_Id = sc.St_Id JOIN Course c 
ON sc.Crs_Id = c.Crs_Id
WHERE sc.Grade IS NOT NULL
ORDER BY 'Student Full Name' , sc.Grade

--6)
SELECT t.top_name , count(*) AS 'number of course' 
FROM Topic t JOIN Course c ON t.Top_Id = c.Top_Id
GROUP BY t.top_name
ORDER BY 'number of course' DESC

--7)

SELECT max(salary) AS 'Max Salary',min(salary) AS 'Min Salary'
FROM Instructor

--8)
SELECT Ins_Name AS 'Instractor Name'
FROM Instructor 
WHERE Salary < (SELECT AVG(salary) FROM Instructor )

--9)
SELECT d.dept_name 
FROM Department d JOIN Instructor i 
ON d.Dept_Id = i.Dept_Id
WHERE salary =(SELECT min(salary) from Instructor )

--10)
SELECT *
from(
SELECT *,DENSE_RANK() OVER (ORDER BY salary DESC) AS MAXSALARY FROM Instructor )
AS MAXSALARYTABLE
WHERE  MAXSALARY<=2

--11)

SELECT  Ins_Name AS 'Instractor Name' ,COALESCE(salary,5000) as'salary'
FROM Instructor

--12)
SELECT concat(s.St_Fname,' ',s.St_Lname) AS 'Student Full Name',concat(super.St_Fname,' ',super.St_Lname) AS 'Super Student Full Name'
FROM Student s  JOIN Student super
ON s.St_super = super.St_Id

--13)
SELECT *
FROM ( SELECT d.* ,i.Salary, DENSE_RANK() OVER (PARTITION BY d.Dept_Name ORDER BY i.salary DESC)AS maxsalary
from department d JOIN Instructor i ON d.Dept_Id = i.Dept_Id)ss
WHERE   maxsalary <=2

--14)
SELECT *
FROM ( SELECT s.*,d.Dept_Name  ,ROW_NUMBER() OVER (PARTITION BY d.dept_name ORDER BY NEWID()) AS RandomRow
FROM Student s JOIN Department d ON s.Dept_Id = d.Dept_Id) AS NewTable
WHERE RandomRow <=2

--15)

DELETE Stud_Course
FROM Student s JOIN Stud_Course sc ON s.St_Id = sc.St_Id
JOIN Department d ON s.Dept_Id = d.Dept_Id
WHERE d.Dept_Name='SD'

--16)
SELECT * INTO NewStudentTable
from student

--17)
SELECT * INTO NewStudentTable2
from student
WHERE St_Id IS NULL


--18)
SELECT top 2  * FROM Student 
ORDER BY Dept_Id
----------------------------------------
SELECT top 2 WITH TIES * FROM Student 
ORDER BY Dept_Id




















------------ part2 ----------


CREATE DATABASE instructorCourseDB


CREATE TABLE instructors(
    id INT,
    first_name varchar(20),
    last_name varchar(20),
    salary MONEY,
    overtime TINYINT UNIQUE,
    BD  DATE default getDate(),
   address varchar(60),
   hiredate  DATE  DEFAULT GETDATE(),

   CONSTRAINT pk_instructors PRIMARY KEY(id),
   CONSTRAINT addressCheck check( address IN ('cairo', 'alex')),
   CONSTRAINT salaryCheck CHECK ( salary BETWEEN 1000 AND 5000),
   Age AS (DATEDIFF(YEAR, BD, GETDATE())),
   netsalary AS (salary+overtime), 
   
)


CREATE TABLE courses(
    cid TINYINT ,
    Cname VARCHAR(50) NOT NULL,
    duration DATE DEFAULT GETDATE() UNIQUE,
    
    CONSTRAINT pk_course PRIMARY KEY(cid)
)


CREATE TABLE instructorCourse(
    i_id INT ,
    cid tinyint,


    CONSTRAINT PK_instructorCourse PRIMARY KEY(i_id,cid),
    CONSTRAINT fk_instructorID FOREIGN KEY (i_id) REFERENCES instructors(id)
    ON UPDATE CASCADE,
    CONSTRAINT fk_courseID FOREIGN KEY (cid) REFERENCES courses(cid)
    ON UPDATE CASCADE
)

CREATE TABLE lab(
    
    LID TINYINT, 
    location varchar(30),
     capacity TINYINT DEFAULT 20,
     cid TINYINT ,


     CONSTRAINT fk_course FOREIGN KEY(cid) REFERENCES courses(cid)
     on DELETE SET NULL
     ON UPDATE CASCADE   ,
     CONSTRAINT pk_lab PRIMARY KEY(LID),


)



    

          