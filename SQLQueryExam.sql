/* Question One; PART B:
(i) Create table Finance */

CREATE TABLE  student (
studentName VARCHAR (150),
StudentID INT NOT NULL,
Birthdate DATE,
YEAR NUMERIC,
MobileNo NUMERIC,
CONSTRAINT pk_std PRIMARY KEY(StudentID));

CREATE TABLE Finance (
StudentID INT NOT NULL,
Tuition_Fee DECIMAL(10,2),
Administration_Fee DECIMAL(10,2),
Exams_Fee DECIMAL(10,2),
Medical_Fee DECIMAL(10,2),
FOREIGN KEY (StudentID) REFERENCES Student(StudentID));

/*(ii) Extract All Y1S1 Students with Their Tuition Fee*/

SELECT s.StudentName, s.StudentID, s.YEAR, f.Tuition_Fee
FROM Student AS s
JOIN Finance AS f 
ON s.StudentID = f.StudentID
WHERE s.YEAR = 'Y1S1';

/*(iii) Students with Tuition Fee ≥ 30,000*/

SELECT s.StudentName, s.StudentID, s.YEAR, f.Tuition_Fee
FROM Student AS s
JOIN Finance AS f 
ON s.StudentID = f.StudentID
WHERE f.Tuition_Fee >= 30000;

/*(iv) Add a New Student Record*/

INSERT INTO Student (StudentName, Birthdate, YEAR, MobileNo)
VALUES ('Dan', '2001-02-20', 'Y1S2', '0723456123');

/*Changing studentName of studentID 26 to Nelson*/
UPDATE student
SET studentName = 'Nelson'
WHERE StudentID = 26

/*(vi). Highest and Lowest Tuition Fee*/

SELECT 
MAX(Tuition_Fee) AS 'Highest Amount',
MIN(Tuition_Fee) AS 'Lowest Amount'
FROM Finance;

/*Question two*/
/* b) Statement to create database named school*/

CREATE DATABASE school
USE school

/*creating the tables*/
CREATE TABLE  student (
name VARCHAR (150),
student_id INT NOT NULL,
address VARCHAR (50),
gender VARCHAR (20)
CONSTRAINT pk_stdt PRIMARY KEY(student_id));

CREATE TABLE  course (
code VARCHAR (20) NOT NULL,
course_name VARCHAR (100),
year NUMERIC,
CONSTRAINT pk_coursecode PRIMARY KEY(code));

CREATE TABLE  department (
dept_number INT NOT NULL,
date DATE,
department_name VARCHAR (100),
CONSTRAINT pk_dept PRIMARY KEY(dept_number));

/* i) Statement to display all records in staff table*/

SELECT *
FROM student

/* ii) add new record to table*/

INSERT INTO department
VALUES ();

/* iii) delete all records from table*/

DELETE FROM course

/* d) updating a record correctly*/

UPDATE student
SET name = 'HARON KIMATHI'
WHERE student_id = 