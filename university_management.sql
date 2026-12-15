CREATE TABLE yagya_Faculty (
    Faculty_ID INT PRIMARY KEY AUTO_INCREMENT,
    Faculty_Name VARCHAR(150) NOT NULL
);

CREATE TABLE yagya_Department (
    Dept_ID INT PRIMARY KEY AUTO_INCREMENT,
    Faculty_ID INT NOT NULL,
    Dept_Name VARCHAR(150) NOT NULL,
    Head_Teacher_ID INT NULL,
    FOREIGN KEY (Faculty_ID) REFERENCES yagya_Faculty(Faculty_ID)
);

CREATE TABLE yagya_Program (
    Program_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_ID INT NOT NULL,
    Program_Name VARCHAR(150) NOT NULL,
    Duration_Years INT NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES yagya_Department(Dept_ID)
);

CREATE TABLE yagya_Course (
    Course_ID INT PRIMARY KEY AUTO_INCREMENT,
    Program_ID INT NOT NULL,
    Course_Code VARCHAR(30) UNIQUE NOT NULL,
    Title VARCHAR(200) NOT NULL,
    Credits INT NOT NULL,
    FOREIGN KEY (Program_ID) REFERENCES yagya_Program(Program_ID)
);

CREATE TABLE yagya_Course_Prerequisite (
    Course_ID INT,
    Prerequisite_Course_ID INT,
    PRIMARY KEY (Course_ID, Prerequisite_Course_ID),
    FOREIGN KEY (Course_ID) REFERENCES yagya_Course(Course_ID),
    FOREIGN KEY (Prerequisite_Course_ID) REFERENCES yagya_Course(Course_ID)
);

CREATE TABLE yagya_Teacher (
    Teacher_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_ID INT NOT NULL,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES yagya_Department(Dept_ID)
);

ALTER TABLE yagya_Department
ADD CONSTRAINT fk_yagya_dept_head
FOREIGN KEY (Head_Teacher_ID) REFERENCES yagya_Teacher(Teacher_ID);

CREATE TABLE yagya_Teacher_Course (
    Teacher_ID INT,
    Course_ID INT,
    Semester VARCHAR(30),
    PRIMARY KEY (Teacher_ID, Course_ID, Semester),
    FOREIGN KEY (Teacher_ID) REFERENCES yagya_Teacher(Teacher_ID),
    FOREIGN KEY (Course_ID) REFERENCES yagya_Course(Course_ID)
);

CREATE TABLE yagya_Student (
    Student_ID INT PRIMARY KEY AUTO_INCREMENT,
    Program_ID INT NOT NULL,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Enrollment_Year INT NOT NULL,
    FOREIGN KEY (Program_ID) REFERENCES yagya_Program(Program_ID)
);

CREATE TABLE yagya_Enrollment (
    Enrollment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Semester VARCHAR(30) NOT NULL,
    Grade VARCHAR(5) NULL,
    FOREIGN KEY (Student_ID) REFERENCES yagya_Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES yagya_Course(Course_ID)
);

CREATE TABLE yagya_Classroom (
    Classroom_ID INT PRIMARY KEY AUTO_INCREMENT,
    Building VARCHAR(100) NOT NULL,
    Room_Number VARCHAR(30) NOT NULL,
    Capacity INT NOT NULL
);

CREATE TABLE yagya_Timetable (
    Timetable_ID INT PRIMARY KEY AUTO_INCREMENT,
    Course_ID INT NOT NULL,
    Classroom_ID INT NOT NULL,
    Teacher_ID INT NOT NULL,
    Day_Of_Week VARCHAR(20) NOT NULL,
    Start_Time TIME NOT NULL,
    End_Time TIME NOT NULL,
    FOREIGN KEY (Course_ID) REFERENCES yagya_Course(Course_ID),
    FOREIGN KEY (Classroom_ID) REFERENCES yagya_Classroom(Classroom_ID),
    FOREIGN KEY (Teacher_ID) REFERENCES yagya_Teacher(Teacher_ID)
);

CREATE TABLE yagya_Examination (
    Exam_ID INT PRIMARY KEY AUTO_INCREMENT,
    Course_ID INT NOT NULL,
    Classroom_ID INT NOT NULL,
    Exam_Date DATE NOT NULL,
    Start_Time TIME NOT NULL,
    Exam_Type VARCHAR(50) NOT NULL,
    FOREIGN KEY (Course_ID) REFERENCES yagya_Course(Course_ID),
    FOREIGN KEY (Classroom_ID) REFERENCES yagya_Classroom(Classroom_ID)
);