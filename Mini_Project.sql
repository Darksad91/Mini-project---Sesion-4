CREATE DATABASE OnlineLearning;
USE OnlineLearning;

-- Student
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Instructor
CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- Course
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- Enrollment
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Result
CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    mid_score FLOAT CHECK (mid_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Student
INSERT INTO Student (name, dob, email) VALUES
('An', '2003-01-01', 'an@gmail.com'),
('Binh', '2002-05-10', 'binh@gmail.com'),
('Cuong', '2003-07-20', 'cuong@gmail.com'),
('Dung', '2001-09-15', 'dung@gmail.com'),
('Huy', '2002-12-01', 'huy@gmail.com');

-- Instructor
INSERT INTO Instructor (name, email) VALUES
('Teacher A', 'a@gmail.com'),
('Teacher B', 'b@gmail.com'),
('Teacher C', 'c@gmail.com'),
('Teacher D', 'd@gmail.com'),
('Teacher E', 'e@gmail.com');

-- Course
INSERT INTO Course (name, description, total_sessions, instructor_id) VALUES
('SQL', 'Learn SQL', 20, 1),
('Java', 'Learn Java', 25, 2),
('Web', 'Learn HTML CSS', 15, 3),
('Python', 'Learn Python', 30, 4),
('C++', 'Learn C++', 20, 5);

-- Enrollment
INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1,1,'2025-01-01'),
(1,2,'2025-01-02'),
(2,1,'2025-01-03'),
(3,3,'2025-01-04'),
(4,4,'2025-01-05');

-- Result
INSERT INTO Result (student_id, course_id, mid_score, final_score) VALUES
(1,1,7,8),
(1,2,6,7),
(2,1,8,9),
(3,3,5,6),
(4,4,9,9);

-- Cập nhật email sinh viên
UPDATE Student
SET email = 'an_new@gmail.com'
WHERE student_id = 1;

-- Cập nhật mô tả khóa học
UPDATE Course
SET description = 'Advanced SQL'
WHERE course_id = 1;

-- Cập nhật điểm cuối kỳ
UPDATE Result
SET final_score = 10
WHERE student_id = 1 AND course_id = 1;

-- Xóa đăng ký không hợp lệ
DELETE FROM Enrollment
WHERE enrollment_id = 5;

-- Xóa kết quả liên quan (nếu cần)
DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

-- Danh sách sinh viên
SELECT * FROM Student;

-- Danh sách giảng viên
SELECT * FROM Instructor;

-- Danh sách khóa học
SELECT * FROM Course;

-- Danh sách đăng ký học
SELECT * FROM Enrollment;

-- Danh sách kết quả
SELECT * FROM Result;