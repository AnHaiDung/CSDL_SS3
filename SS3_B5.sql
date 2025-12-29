create database Ss3_B5;

use Ss3_B5;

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

create table Score(
	Student_id varchar(50),
    Subject_id varchar(50),
    mid_score decimal(4,2) not null,
    final_score decimal(4,2) not null,
    primary key(Student_id,Subject_id ),
    foreign key (Student_id) references student(id_student),
    foreign key (Subject_id) references subject(subject_id),
    check (mid_score >= 0 and mid_score <= 10),
    check (final_score >= 0 and final_score <= 10)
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

insert into Score (student_id, subject_id, mid_score, final_score)
values ('SV001', 'SJ001', 8.5, 9.0), 
('SV001', 'SJ002', 7.0, 8.5),  
('SV001', 'SJ003', 9.0, 9.5),
('SV002', 'SJ002', 8.0, 7.5), 
('SV002', 'SJ005', 9.5, 10.0);

update Score set final_score = 9.2 where student_id = 'SV001';

select * from Score;
select * from Score where  final_score >= 8.0