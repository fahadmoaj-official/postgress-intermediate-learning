
drop table if EXISTS students;
drop table if EXISTS courses;
drop table if EXISTS enrollments;


CREATE Table students (
    student_id SERIAL PRIMARY key,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    country VARCHAR(100),
    enrollment_date Date 
    )


create Table courses(

    course_id SERIAL PRIMARY key,
    course_title  varchar(150),
    category VARCHAR(50),
    price DECIMAL(10,2),
    instructor VARCHAR(100),
    published_year Integer
)


CREATE Table enrollments (
    enrollment_id INTEGER PRIMARY key,
    student_id INTEGER REFERENCES students(student_id),
    course_id INTEGER REFERENCES courses(course_id),
    enrollment_date Date,
    progress_percentage INTEGER ,
    paid_amount DECIMAL(10,2)
)

INSERT INTO students (

    student_id,
    first_name,
    last_name,
    email,
    phone,
    country,
    enrollment_date
)
VALUES
(1, 'Rahim', 'Uddin', 'rahim@email.com', '01711111111', 'Bangladesh', '2023-01-10'),
(2, 'Karim', 'Ahmed', 'karim@email.com', NULL, 'Bangladesh', '2023-01-15'),
(3, 'Sara', 'Khan', 'sara@email.com', '01822222222', 'Pakistan', '2023-02-01'),
(4, 'John', 'Smith', 'john@email.com', NULL, 'USA', '2023-02-10'),
(5, 'Emma', 'Brown', 'emma@email.com', '01933333333', 'UK', '2023-02-20'),
(6, 'Ayaan', 'Ali', 'ayaan@email.com', NULL, 'India', '2023-03-05'),
(7, 'Lina', 'Rahman', 'lina@email.com', '01644444444', 'Bangladesh', '2023-03-12'),
(8, 'Mark', 'Taylor', 'mark@email.com', NULL, 'Australia', '2023-03-25'),
(9, 'Sophia', 'Lee', 'sophia@email.com', '01555555555', 'USA', '2023-04-01'),
(10, 'Daniel', 'Martinez', 'daniel@email.com', NULL, 'Spain', '2023-04-10');

INSERT INTO courses (
    course_id,
    course_title,
    category,
    price,
    instructor,
    published_year
)
VALUES
(1, 'Complete SQL Bootcamp', 'Database', 49.99, 'John Carter', 2021),
(2, 'Advanced JavaScript', 'Programming', 59.99, 'Sarah Miller', 2020),
(3, 'Python for Data Science', 'Data Science', 69.99, 'David Kim', 2022),
(4, 'Web Development with React', 'Programming', 54.99, 'Emily Stone', 2021),
(5, 'Machine Learning Basics', 'AI', 79.99, 'Andrew Ng', 2019),
(6, 'Cloud Computing Fundamentals', 'Cloud', 64.99, 'James Allen', 2020),
(7, 'UI/UX Design Essentials', 'Design', 39.99, 'Laura Scott', 2022),
(8, 'DevOps for Beginners', 'DevOps', 74.99, 'Michael Brown', 2023);


INSERT INTO enrollments (
    enrollment_id,
    student_id,
    course_id,
    enrollment_date,
    progress_percentage,
    paid_amount
)
VALUES
(1, 1, 1, '2023-05-01', 80, 49.99),
(2, 2, 2, '2023-05-03', NULL, 59.99),
(3, 3, 3, '2023-05-05', 60, 69.99),
(4, 4, 1, '2023-05-07', 100, 49.99),
(5, 5, 4, '2023-05-10', 40, 54.99),
(6, 6, 5, '2023-05-12', NULL, 79.99),
(7, 7, 2, '2023-06-01', 90, 59.99),
(8, 8, 6, '2023-06-02', 30, 64.99),
(9, 9, 3, '2023-06-03', 70, 69.99),
(10, 10, 7, '2023-06-04', NULL, 39.99),
(11, 1, 8, '2023-06-05', 20, 74.99),
(12, 2, 1, '2023-06-06', 50, 49.99),
(13, 3, 6, '2023-06-07', NULL, 64.99),
(14, 4, 4, '2023-06-08', 85, 54.99),
(15, 5, 5, '2023-06-09', 60, 79.99);



-- q1 : Display all students and their phone numbers.If the phone number is NULL, show 'Not Provided' using COALESCE.

SELECT
    student_id,
    first_name,
    last_name,
    COALESCE(phone, 'Not Provided') AS phone_number
FROM students;

-- q2 : Show all courses ordered by price (highest to lowest) and limit the result to 5 courses.

select * from courses
ORDER BY price DESC
LIMIT 5


-- q3 : Display courses for page 2, assuming 3 courses per page, using LIMIT and OFFSET.

select * from courses
LIMIT 3 OFFSET 3

-- q4: Update the price of all courses in the Programming category by increasing it 10%.

-- SELECT category, price  from courses

UPDATE courses 
set  price = price * 1.10
WHERE category = 'Programming'


-- q5 : Delete all enrollment records where progress_percentage is NULL.

DELETE from enrollments
WHERE progress_percentage is NULL

-- SELECT * from enrollments


-- q6 : Find the total paid amount per course category using GROUP BY.

select category, sum(price) as Total_paid_amount
FROM courses
GROUP BY category


-- q7 : Show course categories where the average course price is greater than 60 using HAVING.

SELECT
    category,
    ROUND(AVG(price), 2) AS average_price
FROM courses
GROUP BY category
HAVING AVG(price) > 60;


-- q8 : Count how many students are enrolled in each course.


SELECT
    c.course_title,
    COUNT(e.student_id) AS total_students
FROM enrollments AS e
JOIN courses AS c
    ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_title;


-- q9 : Explain what happens if you try to insert an enrollment with a student_id that does not exist in the students table.



-- q10 : Display student full name, course title, and paid amount using an INNER JOIN.


SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS full_name,
    c.course_title,
    e.paid_amount
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id;


-- q-11;  Display all students and their enrolled courses. Include students who have not enrolled in any course using a LEFT JOIN.

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS full_name,
    c.course_title as enorolled_course
FROM students AS s
left JOIN enrollments AS e
    ON s.student_id = e.student_id
left JOIN courses AS c
    ON e.course_id = c.course_id;



-- q12 : Display all courses and their enrolled students.Include courses that have no enrollments using a RIGHT JOIN.

SELECT
    c.course_title as All_course,
    CONCAT(s.first_name, ' ', s.last_name) AS enrolled_students
FROM students AS s
right JOIN enrollments AS e
    ON s.student_id = e.student_id
right JOIN courses AS c
    ON e.course_id = c.course_id;


-- q13 : Display all students and all courses, even if there is no matching enrollment, using a FULL JOIN.

SELECT
    c.course_title as All_course,
    CONCAT(s.first_name, ' ', s.last_name) AS All_student
FROM students AS s
full JOIN enrollments AS e
    ON s.student_id = e.student_id
full JOIN courses AS c
    ON e.course_id = c.course_id;



-- q14 : Show the number of enrollments per year based on enrollment_date.


SELECT
    EXTRACT(YEAR FROM enrollment_date) AS enrollment_year,
    COUNT(student_id) AS total_enrollments
FROM enrollments
GROUP BY EXTRACT(YEAR FROM enrollment_date);


-- q15 : Find the average progress percentage per course, ignoring NULL values.

select c.course_title , round(avg(progress_percentage),2)as avg_progress_percentage from courses as c
JOIN enrollments AS e
    ON e.course_id = c.course_id
GROUP BY c.course_title