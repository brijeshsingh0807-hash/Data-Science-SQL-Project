create database schoolDB;
use schoolDB;
create table students(
student_id int primary key auto_increment,
name varchar (100),
gender varchar (10),
dob date,
phone varchar (15),
address varchar (200),
class_id int
);
create table teachers(
teacher_id int primary key auto_increment,
teacher_name varchar(100),
subject varchar(50),
phone varchar(15),
salary decimal(10,2)
);
create table classes(
class_id int primary key auto_increment,
class_name varchar(50),
section varchar(10),
room_no int
);
create table fees(
fee_id int primary key auto_increment,
student_id int,
total_fee decimal(10,2),
paid_fee decimal(10,2),
payment_date date,
foreign key(student_id)
references students(student_id)
);
create table attendance(
attendance_id int primary key auto_increment,
student_id int,
attendance_date date,
status varchar(20),
foreign key(student_id)
references students(student_id)
);
create table exams(
exam_id int primary key auto_increment,
student_id int,
subject varchar(50),
marks int,
foreign key (student_id)
references students(student_id)
);
insert into classes
(class_name,section,room_no)
values
('10th','A',101),
('11th','B',102),
('12th','C',103);
insert into students
(name,gender,dob,phone,address,class_id)
values
('brijesh','male','2004-04-17','817993081','jaunpur',1),
('ayush','male','2003-07-05','8179976745','varanasi',2),
('abhishek','male','2004-04-15','9559120501','jaunpur',3);
insert into teachers
(teacher_name,subject,phone,salary)
values
('atul','math','8556565226',55000),
('subh','gk','8556555226',50000),
('prateek','science','6556565226',45000);
select*from students;
select*from teachers;
select*from students
where name = 'ayush';
set sql_safe_updates=0;-- update query chalane ke liy.  
set sql_safe_updates=1;-- update karne ke bad ye query chalay taki data safe rhe.
update students
set phone = '8173993081'
where name = 'brijesh';
delete from students
where studant_id;
select students.name,
classes.class_name,
classes.section
from students
join classes
on students.class_id=classes.class_id;
select student_id,
total_fee,
paid_fee,
(total_fee-paid_fee)as remaining_fee
from fees;
select*from attendance
where status = 'present';
select student_id,
sum(marks)as total_marks
from exams
group by student_id;
select count(*)as total_student
from students;