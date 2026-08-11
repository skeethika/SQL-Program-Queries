create table employee(
empno int,
ename varchar(50),
job varchar(30),
mgr int,
hiredate date,
sal decimal(10,2),
comm decimal (10,2),
deptno int
);
select * from employee;

INSERT INTO employee
(empno, ename, job, mgr, hiredate, sal, comm, deptno)
VALUES
(7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20),
(7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30),
(7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250, 500, 30),
(7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20),
(7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30),
(7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30),
(7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10),
(7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20),
(7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, 10),
(7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30),
(7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20),
(7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30),
(7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20),
(7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);

select * from employee;


---ASSIGNMENT ON SPECIAL OPERATORS

--1.COMMISSION IS NULL
select * 
from employee
where comm is null;

--2. NO REPORTING MANAGER
select * 
from employee
where mgr is null;


--3. SALESMAN IN DEPARTMENT 30
select*
from employee
where job='SALESMAN'
and deptno=30;

--4.SALESMAN IN DEPARTMENT 30 WITH SALARY>1500
select *
from employee
where job='SALESMAN'
AND DEPTNO=30;

--5.NAMES STARTING WITH S OR A
select *
from employee
where ename like 'S%'
OR ename like 'A%';

--6.EMPLOYEES NOT IN DEPT 10 & 20
select *
from employee
where deptno not in (10,20);


--7.NAMES NOT STARTING WITH S
select *
from employee
where ename  not like 'S%';

--8.EMPLOYEES HAVING MANAGER IN DEPARTMENT 10
select *
from employee
where deptno=10;

--9.NO MANAGER & NOT IN DEPT 10 OR 30
select *
from employee
where mgr is null
and deptno not in(10,30);

--10.COMMISSION IS NULL AND WORKING as CLERK
select *
from employee
where comm is null
and job='CLERK';

--11.SALESMAN IN DEPT 30 WITH SAL>1500
select *
from employee
where job='SALESMAN'
and deptno=30
and sal>1500;

--12.ANALYSTS IN DEPT 20 WITH SALL>1500
select *
from employee
where job='ANALYSTS'
and deptno=20
and sal>1500;

--13.NAMES SATRING WITH M OR J
select *
from employee
where ename like 'M%'
or ename like 'j%';

--14.ANNUAL SALARY EXCEPT DEPARTMENT 30
select ename ,sal,sal*12 as annual_salary
from employee
where deptno <> 30;

--15.NAMES NOT ENDING WITH ES OR R
select * from employee
where ename not like '%ES'
or ename not like '%R';


--16. 10% SALARY HIKE
select ename ,sal,sal * 1,10 as hiked_salary
from employee;

--17.SALESMAN WITHE AS SECOND AS LAST CHARACTER
select * from employee
where job ='SALESMAN'
and ename like '%E_';

--18.EMPLOYEES JOINED AFTER YEAR 81
select * from employee
where hiredate >'1981-12-31';


--19.EMPLOYEES JOINED IN FEB
select * from employee
where extract (month from hiredate)=2;

--20.EMPLOYEES NOT WORKING AS MANAGER OR CLERKS
select * from employee
where job not in ('MANAGER','CLERK')
and deptno in (10,30)
and sal between 1000 and 2000;

--DEPARTMENT TABLE
create table dept(
deptno int primary key,
dname varchar(20),
loc varchar(20)
);

--Insert value
insert into dept values(10,'ACCOUNTING','NEW YORK'),
(20,'RESEARCH','DALLAS'),
(30,'SALES','CHICAGO'),
(40,'OPERATIONS','BOSTON');

Select * from dept;

---EMPLOYEE & DEP TABLE

--1. DISPLAY ALL EMPLOYEE
select * from employee;

--2.DISPLAY EMPLOYEE NAMES
select ename from employee;

--3.DISPLAY NAME & SALARY
select ename,sal from employee;

--4.DISPLAY COMMISSION & NAME
select comm, ename from employee;

--5.EMPLOYEE ID& DEP
select empno,deptno from employee;

--6.NAME & HIREDATE
select ename , hiredate from employee;

--7.NAME & JOB
select ename , job from employee;

--8.NAME,JOB & SALARY
Select ename , job , sal from employee;

--9.DEPARTMENT NAMES
select dname from dept;

--10.DEPATMENT AND LOCATION
select dname ,loc from dept;



---WHERE CLAUSE 

--1.ANNUAL SALARY OF SMITH
select ename,sal*12 as annual_salary
from employee
where ename='SMITH';


--2.EMPLOYEES WORKING AS CLERK
select ename
from employee
where job='CLERK';


--3.SALARY OF SALESMAN
select ename,sal
from employee
where job='SALESMAN';

--4.EMP EARNINGS>1500
select * from employee
where sal >1500;

--5. DETAILS OF JONES
select * from employee
where ename='JONES';

--6.EMP HIREDATE AFTER 1-JAN-81
select * from employee
where hiredate > '01-JAN-81';

--7.ANNUAL_SAL>1200
select ename , sal, sal*12 as annual_salary
from employee
where sal*12>12000;

--8.EMP IN DEPT 30
select empno
from employee
where deptno=30;

--9.EMP HIRED BEFORE 1981
select ename,hiredate
from employee
where hiredate <'01-jan-81';

--10.EMP WORKING AS MANAGER
selECt * 
from employee
where job='MANAGER';

--11.EMP WITH COMM 1400
select ename , sal 
from employee
where comm=1400;

--12.commission >sal
select * from employee
where comm > sal;





