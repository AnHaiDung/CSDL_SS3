create database Ss3_B2;

use Ss3_B2;

create table student(
	id_student varchar(50) primary key,
    full_name varchar(50) not null,
    date_of_birth date not null,
    email varchar(50) not null unique
);


insert into student(id_student,full_name,date_of_birth,email)
values ('SV001', 'An Dung', '2006-07-06', 'anhaidung@gmail.com'),
('SV002', 'An Minh', '2005-03-15', 'anminh@gmail.com'),
('SV003', 'Bình Minh', '2006-11-20', 'binhminh123@gmail.com'),
('SV005', 'Dung An', '2006-07-06', 'haihai@gmail.com');

update student set email = '2006@gmail.com' where id_student = 'SV003';
update student set date_of_birth = '2006-03-15' where id_student = 'SV002';
delete from student where id_student = 'SV002';

select * from student;
select id_student, full_name from student