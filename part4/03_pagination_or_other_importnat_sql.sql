


SELECT first_name,last_name,student_id
from student
LIMIT 7 OFFSET 4


update student
set email = 'test@gmail.com',
    first_name = 'Upadte...'
WHERE student_id = 2;



select * from student
where student_id =2



DELETE from student
WHERE first_name = 'Upadte...'


select course, country,count(*) from student
group by country,course

SELECT
    course,
    COUNT(*) AS total_students
FROM student
GROUP BY course;



--  count blood group 
select blood_group ,count(*) from student
GROUP BY blood_group


--  find avg age in each course 


select age ,round(avg(age),2) from student
group by age


-- -- 7. Which course has the most students?

select course ,count(*) 
from student
group by course

SELECT course, COUNT(*) AS total_students
FROM student
GROUP BY course
ORDER BY total_students DESC
LIMIT 1;



--  *************having ***********
SELECT course, COUNT(*) AS total_students
FROM student
GROUP BY course
HAVING count(*) in (4,5)


SELECT course, COUNT(*) AS total_students
FROM student
GROUP BY course
HAVING count(*) >= 5




CREATE TABLE users001 (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE posts001 (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    user_id INTEGER REFERENCES users001(id)
);

INSERT INTO users001 (name, email, country)
VALUES
('Fahad', 'fahad@gmail.com', 'Bangladesh'),
('Rahim', 'rahim@gmail.com', 'Bangladesh'),
('John', 'john@gmail.com', 'USA');






INSERT INTO posts001 (title, content, user_id)
VALUES
('Learning SQL', 'Today I learned SELECT queries.', 1),

('PostgreSQL Basics', 'PostgreSQL is powerful.', 1),

('JavaScript Tips', 'Functions are reusable blocks.', 2),

('Node.js Intro', 'Node.js runs JavaScript on the server.', 2),

('My First Blog', 'Hello world from my blog.', 3);

-- INSERT INTO posts001 (title, content)
-- VALUES
-- ('no user', 'Today I learned no user')


select * from posts001;


SELECT title,name  from posts001
join users001 on
       posts001.user_id = users001.id   



SELECT posts001.id,title,name  from posts001
join users001 on
       posts001.user_id = users001.id





SELECT p.id,title,name from posts001 as p
join users001 on
       p.user_id = users001.id

--  inner
SELECT p.id,title,name from posts001 as p
join users001 as u on
       p.user_id = u.id



--  inner join...
SELECT p.id,title,name from posts001 as p
inner join users001 as u on
       p.user_id = u.id


--  left join
SELECT p.id,name,title from users001 as u
left join posts001 as p
on p.user_id = u.id





-- right join
SELECT p.id,name,title from users001 as u
right join posts001 as p
on p.user_id = u.id



-- full join
SELECT p.id,name,title from users001 as u
full join posts001 as p
on p.user_id = u.id



SELECT p.id,title,name from posts001 as p
left join users001 as u on
       p.user_id = u.id




--  croos join

select * from employees
CROSS join department


-- natural
select * from employees
NATURAL join department