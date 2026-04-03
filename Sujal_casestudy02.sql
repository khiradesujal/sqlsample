CREATE DATABASE Sujal_casestudy02;

Use Sujal_casestudy02

CREATE TABLE LOCATION (
  Location_ID INT PRIMARY KEY,
  City VARCHAR(50)
);

INSERT INTO LOCATION (Location_ID, City)
VALUES (122, 'New York'),
       (123, 'Dallas'),
       (124, 'Chicago'),
       (167, 'Boston');


CREATE TABLE DEPARTMENT (
  Department_Id INT PRIMARY KEY,
  Name VARCHAR(50),
  Location_Id INT,
  FOREIGN KEY (Location_Id) REFERENCES LOCATION(Location_ID)
);


INSERT INTO DEPARTMENT (Department_Id, Name, Location_Id)
VALUES (10, 'Accounting', 122),
       (20, 'Sales', 124),
       (30, 'Research', 123),
       (40, 'Operations', 167);

	   CREATE TABLE JOB (
  Job_ID INT PRIMARY KEY,
  Designation VARCHAR(50)
);

CREATE TABLE JOB(
	JOB_ID INT PRIMARY KEY,
	DESIGNATION VARCHAR(20)
);

INSERT  INTO JOB VALUES
(667, 'CLERK'),
(668,'STAFF'),
(669,'ANALYST'),
(670,'SALES_PERSON'),
(671,'MANAGER'),
(672, 'PRESIDENT');


CREATE TABLE EMPLOYEE(
	EMPLOYEE_ID INT,
	LAST_NAME VARCHAR(20),
	FIRST_NAME VARCHAR(20),
	MIDDLE_NAME CHAR(1),
	JOB_ID INT FOREIGN KEY
	REFERENCES JOB(JOB_ID),
	MANAGER_ID INT,
	HIRE_DATE DATE,
	SALARY INT,
	COMM INT,
	DEPARTMENT_ID  INT FOREIGN KEY
	REFERENCES DEPARTMENT(DEPARTMENT_ID)
);

INSERT INTO EMPLOYEE VALUES
(7369,'SMITH','JOHN','Q',667,7902,'17-DEC-84',800,NULL,20),
(7499,'ALLEN','KEVIN','J',670,7698,'20-FEB-84',1600,300,30),
(7505,'DOYLE','JEAN','K',671,7839,'04-APR-85',2850,NULl,30),
(7506,'DENNIS','LYNN','S',671,7839,'15-MAY-85',2750,NULL,30),
(7507,'BAKER','LESLIE','D',671,7839,'10-JUN-85',2200,NULL,40),
(7521,'WARK','CYNTHIA','D',670,7698,'22-FEB-85',1250,500,30);

--Simple Queries: 

--1. List all the employee details. 

Select * from employee;

--2. List all the department details.

select * from department;

--3. List all job details. 

select * from JOB;

--4. List all the locations. 

select * from LOCATION;

--5. List out the First Name, Last Name, Salary, Commission for all Employees. 

select FIRST_NAME, LAST_NAME, SALARY, COMM from employee;

--6. List out the Employee ID, Last Name, Department ID for all employees and alias Employee ID as "ID of the Employee", Last Name as "Name of the Employee", Department ID as "Dep_id". 

select Employee_ID as ID_of_the_Employee, Last_Name as Name_of_the_Employee, DEPARTMENT_ID as Dep_id from EMPLOYEE;

--7. List out the annual salary of the employees with their names only. 

Select CONCAT(First_Name,' ',Last_Name) AS Full_Name, SALARY*12 AS Annual_Salary from EMPLOYEE;

--WHERE Condition: 

--1. List the details about "Smith". 

select * from EMPLOYEE where LAST_NAME = 'SMITH';

--2. List out the employees who are working in department 20. 

Select * from EMPLOYEE where DEPARTMENT_ID = 20;

--3. List out the employees who are earning salary between 2000 and 3000. 

select * from EMPLOYEE where SALARY Between 2000 and 3000;

--4. List out the employees who are working in department 10 or 20. 

select * from EMPLOYEE where DEPARTMENT_ID Between 10 and 20;

--5. Find out the employees who are not working in department 10 or 30. 

Select * from EMPLOYEE where DEPARTMENT_ID NOT IN (10,30);

--6. List out the employees whose name starts with 'L'. 

select * from EMPLOYEE where FIRST_NAME Like 'L%';

--7. List out the employees whose name starts with 'L' and ends with 'E'. 

select * from EMPLOYEE where FIRST_NAME Like 'L%E';

--8. List out the employees whose name length is 4 and start with 'J'. 

select * from EMPLOYEE where FIRST_NAME like 'J___' AND LEN(First_Name) = 4;

--9. List out the employees who are working in department 30 and draw the salaries more than 2500. 

select * from EMPLOYEE where DEPARTMENT_ID = 30 and SALARY > 2500;

--10. List out the employees who are not receiving commission. 

select * from EMPLOYEE where COMM is NULL;

--ORDER BY Clause: 

--1. List out the Employee ID and Last Name in ascending order based on the Employee ID. 

select EMPLOYEE_ID, LAST_NAME from EMPLOYEE Order By EMPLOYEE_ID;

--2. List out the Employee ID and Name in descending order based on salary.

select EMPLOYEE_ID , Concat(FIRST_NAME, ' ', LAST_NAME) AS Name from EMPLOYEE order by SALARY DESC;

--3. List out the employee details according to their Last Name in ascending-order. 

select * from EMPLOYEE order by LAST_NAME;

--4. List out the employee details according to their Last Name in ascending order and then Department ID in descending order. 

select * from EMPLOYEE order by LAST_NAME ASC, Department_ID Desc; 

--GROUP BY and HAVING Clause: 

--1. List out the department wise maximum salary, minimum salary and average salary of the employees. 

select Max(salary) as Maximum_Salary, Min(salary) as Minimum_Salary, AVG(salary) as Average_salary, DEPARTMENT_ID from EMPLOYEE group by DEPARTMENT_ID;

--2. List out the job wise maximum salary, minimum salary and average salary of the employees. 

select MAX(salary) as Maximum_Salary, MIN(salary) as Minimum_Salary, AVG(salary) as Average_salary, JOB_ID from EMPLOYEE group by JOB_ID;

--3. List out the number of employees who joined each month in ascending order. 

SELECT MONTH(HIRE_DATE) AS month, COUNT(*) AS employee_count FROM EMPLOYEE
GROUP BY MONTH(Hire_Date)
ORDER BY employee_count ASC;

--4. List out the number of employees for each month and year in ascending order based on the year and month. 

SELECT YEAR(Hire_Date) as Year, MONTH(HIRE_DATE) AS month, COUNT(*) AS employee_count FROM EMPLOYEE
GROUP BY Year(HIRE_DATE), MONTH(Hire_Date)
ORDER BY employee_count ASC;

--5. List out the Department ID having at least four employees.

select DEPARTMENT_ID, COUNT(*) as employee_count from EMPLOYEE
group by DEPARTMENT_ID
Having COUNT(*) >=4;

--6. How many employees joined in February month. 

select count(*) as Employee_Count from EMPLOYEE where MONTH(Hire_Date) = 2;

--7. How many employees joined in May or June month. 

select count(*) as Employee_Count from EMPLOYEE where MONTH(Hire_Date) IN (5,6);

--8. How many employees joined in 1985? 


select count(*) as Employee_Count from EMPLOYEE where YEAR(Hire_Date) = 1985;

--9. How many employees joined each month in 1985? 

SELECT MONTH(HIRE_DATE) AS month, COUNT(*) AS employee_count FROM EMPLOYEE
WHERE YEAR(HIRE_DATE) = 1985
GROUP BY MONTH(HIRE_DATE)
ORDER BY month;

--10. How many employees were joined in April 1985? 

SELECT COUNT(*) AS employee_count FROM EMPLOYEE
WHERE YEAR(HIRE_DATE) = 1985 and MONTH(HIRE_DATE) = 4;

--11. Which is the Department ID having greater than or equal to 3 employees joining in April 1985? 

SELECT DEPARTMENT_ID, COUNT(*) AS employee_count FROM EMPLOYEE
WHERE YEAR(HIRE_DATE) = 1985 AND MONTH(HIRE_DATE) = 4
GROUP BY DEPARTMENT_ID
HAVING COUNT(*) >= 3;


--Joins: 

--1. List out employees with their department names. 

SELECT E.EMPLOYEE_ID, E.FIRST_NAME, E.LAST_NAME, D.NAME AS DEPARTMENT_NAME FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;

--2. Display employees with their designations. 

SELECT E.EMPLOYEE_ID, E.FIRST_NAME, E.LAST_NAME, J.DESIGNATION FROM EMPLOYEE E
JOIN JOB J ON E.JOB_ID = J.JOB_ID;

--3. Display the employees with their department names and city. 

SELECT E.EMPLOYEE_ID, E.FIRST_NAME, E.LAST_NAME, D.NAME AS DEPARTMENT_NAME, L.CITY FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
JOIN LOCATION L ON D.LOCATION_ID = L.LOCATION_ID;

--4. How many employees are working in different departments? Display with department names. 

SELECT D.NAME AS DEPARTMENT_NAME, COUNT(E.EMPLOYEE_ID) AS EMPLOYEE_COUNT FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
GROUP BY D.NAME;

--5. How many employees are working in the sales department? 

SELECT COUNT(*) AS EMPLOYEE_COUNT FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE D.NAME = 'Sales';

--6. Which is the department having greater than or equal to 3 employees and display the department names in ascending order.

SELECT D.NAME AS DEPARTMENT_NAME, COUNT(E.EMPLOYEE_ID) AS EMPLOYEE_COUNT FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
GROUP BY D.NAME
HAVING COUNT(E.EMPLOYEE_ID) >= 3
ORDER BY D.NAME;

--7. How many employees are working in 'Dallas'? 

SELECT COUNT(*) AS EMPLOYEE_COUNT FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
JOIN LOCATION L ON D.LOCATION_ID = L.LOCATION_ID
WHERE L.CITY = 'Dallas';

--8. Display all employees in sales or operation departments. 

SELECT E.EMPLOYEE_ID, E.FIRST_NAME, E.LAST_NAME, D.NAME AS DEPARTMENT_NAME FROM EMPLOYEE E
JOIN DEPARTMENT D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE D.NAME IN ('Sales', 'Operations');


--CONDITIONAL STATEMENT 

--1. Display the employee details with salary grades. Use conditional statement to create a grade column. 

SELECT EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY,
    CASE 
        WHEN SALARY >= 5000 THEN 'A'
        WHEN SALARY >= 3000 THEN 'B'
        WHEN SALARY >= 2000 THEN 'C'
        ELSE 'D'
    END AS SALARY_GRADE
FROM EMPLOYEE;

--2. List out the number of employees grade wise. Use conditional statement to create a grade column. 

SELECT 
    CASE 
        WHEN SALARY >= 5000 THEN 'A'
        WHEN SALARY >= 3000 THEN 'B'
        WHEN SALARY >= 2000 THEN 'C'
        ELSE 'D'
    END AS SALARY_GRADE,
    COUNT(*) AS EMPLOYEE_COUNT
FROM EMPLOYEE
GROUP BY 
    CASE 
        WHEN SALARY >= 5000 THEN 'A'
        WHEN SALARY >= 3000 THEN 'B'
        WHEN SALARY >= 2000 THEN 'C'
        ELSE 'D'
    END;

--3. Display the employee salary grades and the number of employees between 2000 to 5000 range of salary. 

SELECT 
    CASE 
        WHEN SALARY >= 5000 THEN 'A'
        WHEN SALARY >= 3000 THEN 'B'
        WHEN SALARY >= 2000 THEN 'C'
    END AS SALARY_GRADE,
    COUNT(*) AS EMPLOYEE_COUNT
FROM EMPLOYEE
WHERE SALARY BETWEEN 2000 AND 5000
GROUP BY 
    CASE 
        WHEN SALARY >= 5000 THEN 'A'
        WHEN SALARY >= 3000 THEN 'B'
        WHEN SALARY >= 2000 THEN 'C'
    END;


--Subqueries: 

--1. Display the employees list who got the maximum salary. 

SELECT * FROM EMPLOYEE WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEE);

--2. Display the employees who are working in the sales department. 

SELECT * FROM EMPLOYEE WHERE DEPARTMENT_ID = (SELECT DEPARTMENT_ID FROM DEPARTMENT WHERE NAME = 'Sales');

--3. Display the employees who are working as 'Clerk'. 

SELECT * FROM EMPLOYEE WHERE JOB_ID = (SELECT JOB_ID FROM JOB WHERE DESIGNATION = 'CLERK');

--4. Display the list of employees who are living in 'Boston'. 

SELECT * FROM EMPLOYEE 
WHERE DEPARTMENT_ID IN (SELECT DEPARTMENT_ID FROM DEPARTMENT 
	WHERE LOCATION_ID = (SELECT LOCATION_ID FROM LOCATION 
		WHERE CITY = 'Boston'));

--5. Find out the number of employees working in the sales department. 

SELECT COUNT(*) AS EMPLOYEE_COUNT FROM EMPLOYEE
WHERE DEPARTMENT_ID = (SELECT DEPARTMENT_ID FROM DEPARTMENT WHERE NAME = 'Sales');

--6. Update the salaries of employees who are working as clerks on the basis of 10%. 

UPDATE EMPLOYEE SET SALARY = SALARY * 1.10 
WHERE JOB_ID = (SELECT JOB_ID FROM JOB WHERE DESIGNATION = 'CLERK');

--7. Display the second highest salary drawing employee details. 

SELECT * FROM EMPLOYEE
WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEE WHERE SALARY < (SELECT MAX(SALARY) FROM EMPLOYEE));

--8.List out the employees who earn more than every employee in department 30. 

SELECT * FROM EMPLOYEE
WHERE SALARY > (SELECT MAX(SALARY) FROM EMPLOYEE WHERE DEPARTMENT_ID = 30);

--9.Find out which department has no employees. 

SELECT D.DEPARTMENT_ID, D.NAME FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
WHERE E.EMPLOYEE_ID IS NULL;

--10. Find out the employees who earn greater than the average salary for their department.

SELECT * FROM EMPLOYEE E1
WHERE SALARY > (SELECT AVG(SALARY) FROM EMPLOYEE E2 WHERE E1.DEPARTMENT_ID = E2.DEPARTMENT_ID);
