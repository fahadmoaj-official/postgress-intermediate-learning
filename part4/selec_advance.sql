

drop table if EXISTS student

create Table student (
    student_id SERIAL PRIMARY key,
    first_name VARCHAR(100) not null,
    last_name VARCHAR(100) not null,
    age INTEGER ,
    grade char(2),
    course varchar(100),
    email varchar(50) UNIQUE,
      dob date,
    blood_group VARCHAR(5),
    country VARCHAR(50)
)


INSERT INTO student (
    first_name,
    last_name,
    age,
    grade,
    course,
    email,
    dob,
    blood_group,
    country
)
VALUES
('Fahad', 'Sarker', 22, 'A+', 'CSE', 'fahad1@gmail.com', '2004-01-15', 'B+', 'Bangladesh'),
('Rahim', 'Khan', 21, 'A', 'EEE', 'rahim@gmail.com', '2003-05-20', 'O+', 'Bangladesh'),
('Karim', 'Ahmed', 23, 'B+', 'CSE', 'karim@gmail.com', '2002-07-11', 'A+', 'India'),
('Nusrat', 'Jahan', 20, 'A+', 'BBA', 'nusrat@gmail.com', '2004-09-02', 'AB+', 'Bangladesh'),
('Ayesha', 'Akter', 22, 'B', 'LAW', 'ayesha@gmail.com', '2003-02-14', 'O-', 'Pakistan'),
('John', 'Smith', 24, 'A', 'CSE', 'john@gmail.com', '2001-12-01', 'A+', 'USA'),
('Emma', 'Wilson', 21, 'A+', 'EEE', 'emma@gmail.com', '2004-03-18', 'B-', 'Canada'),
('Noah', 'Brown', 23, 'B+', 'BBA', 'noah@gmail.com', '2002-11-23', 'O+', 'USA'),
('Sophia', 'Davis', 20, 'A', 'LAW', 'sophia@gmail.com', '2005-01-10', 'AB+', 'UK'),
('Liam', 'Taylor', 22, 'B', 'CSE', 'liam@gmail.com', '2003-06-05', 'A-', 'Australia'),
('Arif', 'Hasan', 21, 'A+', 'EEE', 'arif@gmail.com', '2004-08-12', 'B+', 'Bangladesh'),
('Mim', 'Chowdhury', 23, 'B+', 'BBA', 'mim@gmail.com', '2002-04-17', 'O+', 'Bangladesh'),
('Samiul', 'Islam', 22, 'A', 'LAW', 'samiul@gmail.com', '2003-10-09', 'A+', 'Bangladesh'),
('Priya', 'Sharma', 20, 'A+', 'CSE', 'priya@gmail.com', '2005-07-28', 'AB-', 'India'),
('David', 'Miller', 24, 'B', 'EEE', 'david@gmail.com', '2001-09-14', 'O-', 'USA'),
('Sara', 'Lee', 21, 'A', 'BBA', 'sara@gmail.com', '2004-12-30', 'B+', 'Singapore'),
('Tanvir', 'Hossain', 23, 'B+', 'CSE', 'tanvir@gmail.com', '2002-05-22', 'A+', 'Bangladesh'),
('Jessica', 'Moore', 22, 'A+', 'LAW', 'jessica@gmail.com', '2003-03-03', 'O+', 'Canada'),
('Hasib', 'Rahman', 20, 'A', 'EEE', 'hasib@gmail.com', '2005-11-16', 'B-', 'Bangladesh'),
('Olivia', 'Martin', 21, 'B+', 'BBA', 'olivia@gmail.com', '2004-02-08', 'AB+', 'UK');




select * from student;


-- type alise
SELECT first_name as f_name,
last_name as l_name,age,student_id
from student 
ORDER BY student_id DESC;


-- distinc value only unique value
select DISTINCT country  from student


select * from student
where grade ILIKE 'A%'


select * from student
WHERE age BETWEEN 20 and 22


select max(*) from student



SELECT *
FROM student
WHERE age = (
    SELECT MAX(age)
    FROM student
);


select * from student
WHERE country in ('Bangladesh','USA')


select * from student
WHERE age  in ( 23,24)


SELECT * FROM student
WHERE age not BETWEEN 21 AND 23;


select * from student
where first_name iLIKE 'N_____'



SELECT upper(first_name) , first_name,last_name from student


SELECT length(first_name) , first_name,last_name from student

SELECT concat(first_name ,last_name) , first_name,last_name from student