create database std_rec;
use std_rec;

create table student(
std_id int primary key,
std_name varchar (50) );
insert into student values
(1,'Ali'),
(2,'Sana'),
(3,'Yusra'),
(4,'Wasi');
select * from student;

create table course(
course_id int primary key,
course_name varchar (50) );
insert into course values
(101,'OS'),
(102,'ML'),
(103,'DBMS')
select * from course; 

create table Enrollments
(std_id int , 
course_id int);
insert into Enrollments values
(1,101),
(1,101),
(2,102),
(3,103) ;
select * from Enrollments;

--inner join
SELECT s.std_name, c.course_name 
FROM student s
inner join Enrollments e on s.std_id = e.std_id
inner join course c on e.course_id = c.course_id;

--outer join
SELECT s.std_name, c.course_name 
FROM student s
Full outer join Enrollments e on s.std_id = e.std_id
Full outer join course c on e.course_id = c.course_id;

--left join
SELECT s.std_name, c.course_name 
FROM student s
left join Enrollments e on s.std_id = e.std_id
left join course c on e.course_id = c.course_id;

--right join
SELECT s.std_name, c.course_name 
FROM student s
right join Enrollments e on s.std_id = e.std_id
right join course c on e.course_id = c.course_id;

--cross join
SELECT s.std_name, c.course_name 
FROM student s
cross join course c;
