create database ss3_g2;
use ss3_g2;
drop database ss3_g2;

create table Student(
	student_id varchar(10) primary key ,
    full_name varchar(50) not null,
    dob date not null,
    email varchar(50) not null unique
);
create table Subjects (
	subject_id varchar(10) primary key,
    subject_name varchar(50) not null,
    credits int not null check(credits > 0)
);
create table Enrollment (
	student_id varchar(10),
    subject_id varchar(10),
    enroll_date date not null,
    
    constraint pk primary key(student_id, subject_id),
    constraint fk_enroll_student foreign key(student_id) references Student(student_id),
    constraint fk_enroll_subject foreign key(subject_id) references Subjects(subject_id)
);
insert into Subjects values 
('INT1329', 'Toán rời rạc 1', 3 ),
('INT1328', 'Toán rời rạc 2', 4 ),
('INT1327', 'Toán cao cấp', 3 ),
('INT1326', 'Cơ sở dữ liệu', 3 ),
('INT1325', 'Lâp trình web', 3 );

insert into Student values 


insert into Enrollment values 
('b24dtcn200', 'INT1329', '2025-12-29'),
('b24dtcn200', 'INT1328', '2025-12-29'),
('b24dtcn200', 'INT1327', '2025-12-29'),
('b24dtcn201', 'INT1329', '2025-12-29'),
('b24dtcn201', 'INT1325', '2025-12-29');

select * from Enrollment;
select * from Enrollment where student_id = 'b24dtcn201';