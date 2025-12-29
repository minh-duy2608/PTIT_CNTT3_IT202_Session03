create database ss3_k1;
use ss3_k1;


create table Student(
	student_id varchar(10) primary key ,
    full_name varchar(50) not null,
    dob date not null,
    email varchar(50) not null unique
);

insert into Student values 
('b24dtcn200', 'nguyễn minh duy', '2000-11-11', 'duy@gmail.com'),
('b24dtcn201', 'nguyễn hoàng nhật', '2000-11-12', 'nhat@gmail.com'),
('b24dtcn202', 'lê thành long', '2000-11-13', 'long@gmail.com'),
('b24dtcn203', 'hoàng thiên sơn', '2000-11-14', 'son@gmail.com');

select * from Student;
select student_id as `Mã SV`, full_name as `Họ tên` from Student;