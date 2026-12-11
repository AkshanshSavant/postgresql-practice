----------------------///MANY TO MANY RELATIONSHIP///---------------------------
-------Here I practiced many to many relationship type---------------
----by taking example of Institute Database-----------------

-----Courses Table---------
CREATE TABLE courses
(
c_id SERIAL PRIMARY KEY,
c_name VARCHAR(150) NOT NULL,
c_fee INT NOT NULL
);

-----Student Table------------
CREATE TABLE students
(
s_id SERIAL PRIMARY KEY,
s_name VARCHAR(150) NOT NULL
);

----Enrollment Table-----------
CREATE TABLE enrollment
(
e_id SERIAL PRIMARY KEY,
e_date DATE NOT NULL, 
s_id INT NOT NULL,
c_id INT NOT NULL,
FOREIGN KEY (s_id) REFERENCES students(s_id),
FOREIGN KEY (c_id) REFERENCES courses(c_id)
);


------------INSERTING VALUES INTO Courses Table------------
INSERT INTO courses(c_name, c_fee)
VALUES
('Mathematics', 500),
('Physics', 600),
('Chemistry', 700);

SELECT * FROM courses;

------------INSERTING VALUES INTO Student Table------------
INSERT INTO students(s_name)
VALUES
('Raju'), 
('Sham'), 
('Alex');

SELECT * FROM students;

------------INSERTING VALUES INTO Enrollment Table------------
INSERT INTO enrollment(e_date, s_id, c_id)
VALUES
('2024-01-01', 1,1), --Raju enrolled in Mathematics 
('2024-01-15', 1,2), --Raju enrolled in Physics
('2024-02-01', 1,2), --Raju enrolled in Physics
('2024-02-15', 3,2), --Sham enrolled in Chemistry 
('2024-03-25', 3,3); --Sham enrolled in Chemistry

SELECT * FROM enrollment; 


--------//TASK- Give Student name, courses name enrolled in,-----------
----enrollment date, fees of courses enrolled together in table------
SELECT s.s_name AS Student_Name , c.c_name AS Courses_Enrolled_In, 
e.e_date AS Enrollment_Date, c.c_fee AS Course_Fees FROM enrollment e

JOIN 
students s ON s.s_id = e.s_id

JOIN
courses c ON c.c_id = e.c_id;


--------//TASK-2 Find how much total amount Raju has spent on courses.---------------
---fees, student name, courses name------------
----sum of fees-----
select s.s_name AS Student_name, SUM(c.c_fee) AS Total_Fees_Paid 
from enrollment e
JOIN students s 
ON s.s_id = e.s_id
JOIN courses c 
ON c.c_id = e.c_id
WHERE s.s_name = 'Raju'
GROUP BY s.s_name; 

