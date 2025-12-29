create database Ss3_B3;

use Ss3_B3;

create table subject(
	subject_id varchar(50) primary key,
    subject_name varchar(50) not null,
    credit int not null,
    check (credit > 0)
);


insert into subject(subject_id,subject_name,credit)
values ('SJ001', 'Toan', 3),
('SJ002', 'Hoa', 4),
('SJ003', 'Ly', 3),
('SJ005', 'Sinh', 2);

update subject set credit = '3' where subject_id = 'SJ002';
update subject set subject_name = 'Van' where subject_id = 'SJ005';

select * from subject;
