USE Company_SD


--1)
SELECT D.Dependent_name,e.fname
FROM Dependent d JOIN Employee e
ON d.ESSN = e.SSN
WHERE e.sex='f' AND d.Sex='f'
UNION 
SELECT D.Dependent_name,e.fname
FROM Dependent d JOIN Employee e
ON d.ESSN = e.SSN
WHERE e.sex='m' AND d.Sex='m'


--2)
SELECT p.pname,sum(w.hours)
FROM Works_for w JOIN project p
ON p.Pnumber=w.Pno
GROUP BY  p.pname

--3)
SELECT concat(e.fname,' ',e.lname) AS 'Full Name',mgr.fname
FROM Employee e JOIN Employee mgr
ON e.Superssn = mgr.ssn
WHERE mgr.Fname='Kamel' AND mgr.Lname='Mohamed'

--4)
SELECT d.* ,e.ssn
FROM Departments d JOIN Employee e ON 
d.Dnum = e.Dno
WHERE e.SSN IN (SELECT min(SSN) FROM  Employee WHERE Dno is NOT null )
--
select TOP 1 d.Dname, min(e.SSN) AS 'smallest id'
from Departments d join Employee e
on d.Dnum = e.Dno
group by d.Dname
ORDER BY min(e.SSN) ASC

--5)
SELECT d.Dname,max(e.Salary) AS 'MaxSalary',min(e.Salary) AS 'MinSalary' ,avg(e.Salary) AS 'AvgSalary' 
FROM Departments d JOIN Employee e 
ON d.Dnum = e.Dno
GROUP BY  d.Dname

--6)
SELECT concat(e.fname,' ',lname) AS 'Full Name' 
FROM Employee e JOIN Departments d ON e.ssn = d.MGRSSN
WHERE d.MGRSSN not IN  (SELECT essn FROM dependent)

--7)
SELECT d.Dname,d.dnum,avg(e.Salary) AS 'avrage salary',count(e.lname) AS 'number of employees'  
FROM Departments d JOIN Employee e 
ON d.Dnum = e.Dno
GROUP BY  d.Dname,d.dnum
HAVING 	 avg(e.Salary) <(SELECT avg(salary) from employee)

--8)
SELECT concat(e.fname,' ',e.lname) AS 'Full Name' , p.pname,d.Dname
FROM Employee e JOIN Departments d 
ON e.Dno = d.Dnum JOIN Project p 
ON d.Dnum = p.Dnum 
ORDER by d.Dnum asc , 'Full Name' ASC

--9)
select (SELECT max(salary)  from Employee ) AS '1st max',
( SELECT max(salary)  from Employee
WHERE  salary< (SELECT max(salary)  from Employee )) AS '2st max' 


--10)
SELECT concat(fname,' ',lname) AS 'Full Name'
FROM Employee 
INTERSECT
SELECT Dependent_name
FROM Dependent

--11)
SELECT *
from Employee e
WHERE  EXISTS (SELECT essn from dependent   )



--12)
INSERT INTO Departments (Dname,Dnum,MGRSSN,[MGRStart Date]) VALUES 
(
'DEPT IT',100,112233, '1-11-2006')

--13)
UPDATE Departments
SET MGRSSN=968574
WHERE Dnum=100

UPDATE Departments
SET MGRSSN=102672
WHERE Dnum=20

UPDATE Employee
SET Superssn=102672
WHERE ssn=102660

--14)
DELETE  FROM Dependent 
WHERE ESSN =223344


UPDATE Employee
SET Superssn=102672
WHERE Superssn=223344

UPDATE Employee
SET dno=100
WHERE ssn=968574

UPDATE Departments
SET MGRSSN=102672
WHERE MGRSSN=223344

DELETE  FROM Employee 
WHERE SSN =223344

--15)

UPDATE employee
SET Salary*=1.2
FROM employee e JOIN departments D 
ON e.dno=d.dnum 
JOIN project p 
ON d.dnum=p.dnum 
WHERE p.pname='Al Rabwah'
