create database Ss3_B4;

use Ss3_B4;

create table student(
	id_student varchar(50) primary key,
    full_name varchar(50) not null,
    date_of_birth date not null,
    email varchar(50) not null unique
);

create table subject(
	subject_id varchar(50) primary key,
    subject_name varchar(50) not null,
    credit int not null,
    check (credit > 0)
);

create table enrollment(
	Student_id varchar(50),
    Subject_id varchar(50),
    Enroll_date date not null,
    primary key(Student_id,Subject_id ),
    foreign key (Student_id) references student(id_student),
    foreign key (Subject_id) references subject(subject_id)
);


insert into student(id_student,full_name,date_of_birth,email)
values ('SV001', 'An Dung', '2006-07-06', 'anhaidung@gmail.com'),
('SV002', 'An Minh', '2005-03-15', 'anminh@gmail.com'),
('SV003', 'Bình Minh', '2006-11-20', 'binhminh123@gmail.com');

insert into subject(subject_id,subject_name,credit)
values ('SJ001', 'Toan', 3),
('SJ002', 'Hoa', 4),
('SJ003', 'Ly', 3),
('SJ005', 'Sinh', 2);

insert into enrollment (student_id, subject_id, enroll_date)
values ('SV001', 'SJ001', '2025-09-01'), 
('SV001', 'SJ002', '2025-09-01'),  
('SV001', 'SJ003', '2025-09-02'),
('SV002', 'SJ002', '2025-09-01'),
('SV002', 'SJ005', '2025-09-01');

select * from enrollment;
select * from enrollment where student_id = 'SV001'