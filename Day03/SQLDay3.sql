-- 1)
 SELECT  Fname,Lname,salary,Dno
  FROM employee

--2)
SELECT * FROM Employee

--3)
SELECT pname,plocation,dnum
FROM project

--4)
SELECT fname+' '+lname AS fullName , (salary*0.1) AS annualSalary
from employee

--5)
SELECT ssn , fname+' '+lname AS fullName
FROM employee 
WHERE salary>1000

--6)
SELECT ssn , fname+' '+lname AS fullName
FROM employee 
WHERE salary*12>10000

--7)
SELECT fname, salary
FROM employee
WHERE sex='f'

--8)
SELECT 	dnum,dname
FROM departments
WHERE mgrssn= 968574

--9)
SELECT pnumber,pname,plocation
FROM project
WHERE dnum=10

--10)
SELECT e.fname , e.ssn,d.dname,d.dnum
FROM departments d JOIN employee e 
ON d.mgrssn=e.ssn

--11)
SELECT d.dname,d.dnum,p.pname
FROM departments d JOIN project p
ON d.dnum=p.dnum
						
--12)
SELECT d.* ,e.fname
FROM Dependent d JOIN employee e
ON d.Essn=e.ssn

--13)
SELECT pnumber,pname,plocation
FROM project 
WHERE city IN ('alex','cairo')

--14)
SELECT *
FROM project 
WHERE pname LIKE 'a%'

--15)
SELECT e.* ,d.dnum
FROM departments d JOIN employee e 
ON d.dnum=e.dno
WHERE d.dnum=30

--16)
SELECT e.fname+' '+e.lname AS 'Full name',p.pname,
w.hours
FROM employee e JOIN works_for w
ON w.essn=e.ssn JOIN project p 
ON p.pnumber=w.pno JOIN departments	d
ON d.dnum=p.dnum
WHERE p.pname ='AL Rabwah' AND w.hours>=10 AND d.dnum=10

--17)
SELECT e.fname+' '+e.lname AS 'Full name',p.pname
FROM employee e JOIN departments d 
ON e.dno=d.dnum JOIN project p 
ON p.dnum=d.dnum
ORDER BY p.pname


--18)
SELECT p.pnumber,d.dname,e.lname,e.address,e.bdate
FROM project p JOIN departments d
ON p.dnum=d.dnum JOIN employee e 
ON d.mgrssn=e.ssn
WHERE p.city='cairo'

--19)
SELECT e.* 
FROM employee e JOIN departments d 
ON e.ssn= d.mgrssn

--20)
SELECT e.*,d.*
from employee e LEFT JOIN dependent d 
ON e.ssn=d.essn
ORDER BY fname

--21)
INSERT INTO employee values(
'belal','waleed',102672,'2002/07/30','504portsaid','m',3000,112233,30)

--22)
INSERT INTO employee (fname,lname,ssn,bdate,address,sex) values(
'mohamed','hussin',102660,'2001/11/21','524portsaid','m')

--23)
UPDATE employee  
SET salary=salary+salary*0.20
WHERE ssn=102672

--24)
SELECT getdate() AS 'currant time'

--25)
SELECT format(getdate(),'yyyy/MM/dd') AS 'currant time'

--26)
SELECT CONVERT(VARCHAR(8), GETDATE(), 112) AS FormattedDate;


