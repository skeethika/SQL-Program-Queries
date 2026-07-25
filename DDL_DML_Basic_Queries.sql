---create table
create table student(
id int primary key,
name varchar(50),Age int,
department varchar(30)
);

---insert data
insert into student(id,name,age,department)
values(1,'anu',20,'bca');

---veiw all data
select *from student;

---view specific column
select name,department
from student;


---update data
update student
set age=21
where id=1;

---delete data
delete from student
where id=1;

---rename table
alter table student
rename to students;

---rename column
alter table students
rename column name to student_name;

---to view table
select * from students;

---add single column 
alter table students
add column marks int;

---add multiple column
alter table students
add column email varchar(100),
add column phone_no bigint,
add column address varchar(200);

---modify existing column
alter table students
alter column address type text;

---insert mulitple data
insert into students(id,student_name,age,department,marks,email,phone_no,address)
values
(1, 'Rahul', 20, 'BCA', 85, 'rahul@gmail.com', '9876543210', 'Chennai'),
(2, 'Priya', 21, 'B.Com', 91, 'priya@gmail.com', '9876543211', 'Salem'),
(3, 'Arun', 19, 'B.Sc', 78, 'arun@gmail.com', '9876543212', 'Coimbatore'),
(4, 'Divya', 22, 'MBA', 88, 'divya@gmail.com', '9876543213', 'Erode'),
(5, 'Kavin', 20, 'BBA', 82, 'kavin@gmail.com', '9876543214', 'Madurai'),
(6, 'Meena', 21, 'BCA', 95, 'meena@gmail.com', '9876543215', 'Trichy'),
(7, 'Vignesh', 23, 'MCA', 87, 'vignesh@gmail.com', '9876543216', 'Namakkal'),
(8, 'Sneha', 20, 'B.Tech', 90, 'sneha@gmail.com', '9876543217', 'Karur'),
(9, 'Ajith', 22, 'B.Sc', 76, 'ajith@gmail.com', '9876543218', 'Dharmapuri'),
(10, 'Nisha', 21, 'MBA', 93, 'nisha@gmail.com', '9876543219', 'Hosur');


---OPERATORS

---1.ARITHMETIC
select marks + 10 as update_marks
from students;

---2.COMPARSION
select * from students
where age > 20;

select * from students;

---3.LOGICAL
select * from students 
where department ='MBA' and marks > 80;

---4.SPECIAL
--BETWEEN
select * from students
where marks between 70 and 80;

--IN
select * from students
where department in ('BCA','MBA');

--LIKE
select * from students
where student_name like '%a';

--IS NULL
select * from students
where email is null;

---FUNCTIONS
--Groupby
--1.COUNT
select department, count(*) as total_students
from students
group by department;


--2.SUM
select sum(marks)as total_marks
from students;

select id,sum(marks),count(*)
from students
group by id;

--3.AVG
select department,avg(marks) as average_marks
from students
group by department;

--4.MAX
select department, max(marks) as highest_marks
from students
group by department;

--5.MIN
select department , min(marks) as lowest_marks
from students
group by department;


--Order by
--1.ASC

select * from students
order by marks asc;

--2.DESC

select * from students
order by marks desc;

--3.ASC A-Z

select * from students
order by student_name asc;

--4.DESC

select * from students
order by student_name desc;

---USING ORDERBY & GROUPBY

select department, count(*) as total_students
from students
group by department
order by total_students desc;







