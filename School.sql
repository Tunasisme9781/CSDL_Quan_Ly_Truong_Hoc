create database schooldb;
create table students (
student_id serial primary key,
name varchar(100) not null,
dob date
);
create table courses (
course_id serial primary key,
course_name varchar(100) not null,
credits int
);
create table enrollments (
enrollment_id serial primary key,
student_id int references students(student_id),
course_id int references courses(course_id),
grade char(1),
constraint check_grade check (grade in ('A','B','C','D','F'))
);  