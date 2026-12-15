CREATE TABLE yagya_Teacher (
    Teacher_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE yagya_Class (
    Class_ID INT PRIMARY KEY AUTO_INCREMENT,
    Class_Name VARCHAR(50) NOT NULL,
    Class_Teacher_ID INT NULL,
    FOREIGN KEY (Class_Teacher_ID) REFERENCES yagya_Teacher(Teacher_ID)
);

CREATE TABLE yagya_Section (
    Section_ID INT PRIMARY KEY AUTO_INCREMENT,
    Class_ID INT NOT NULL,
    Section_Name VARCHAR(20) NOT NULL,
    FOREIGN KEY (Class_ID) REFERENCES yagya_Class(Class_ID)
);

CREATE TABLE yagya_Subject (
    Subject_ID INT PRIMARY KEY AUTO_INCREMENT,
    Subject_Name VARCHAR(100) NOT NULL,
    Subject_Code VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE yagya_Teacher_Subject_Class (
    Teacher_ID INT,
    Subject_ID INT,
    Class_ID INT,
    PRIMARY KEY (Teacher_ID, Subject_ID, Class_ID),
    FOREIGN KEY (Teacher_ID) REFERENCES yagya_Teacher(Teacher_ID),
    FOREIGN KEY (Subject_ID) REFERENCES yagya_Subject(Subject_ID),
    FOREIGN KEY (Class_ID) REFERENCES yagya_Class(Class_ID)
);

CREATE TABLE yagya_Parent_Guardian (
    Guardian_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(150),
    Address VARCHAR(255)
);

CREATE TABLE yagya_Bus_Driver (
    Driver_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    License_Number VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE yagya_Bus_Route (
    Route_ID INT PRIMARY KEY AUTO_INCREMENT,
    Route_Name VARCHAR(100) NOT NULL,
    Driver_ID INT NULL,
    Route_Fee DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (Driver_ID) REFERENCES yagya_Bus_Driver(Driver_ID)
);

CREATE TABLE yagya_Student (
    Student_ID INT PRIMARY KEY AUTO_INCREMENT,
    Section_ID INT NOT NULL,
    Guardian_ID INT NOT NULL,
    Route_ID INT NULL,
    Name VARCHAR(150) NOT NULL,
    DOB DATE,
    Admission_Number VARCHAR(50) UNIQUE NOT NULL,
    FOREIGN KEY (Section_ID) REFERENCES yagya_Section(Section_ID),
    FOREIGN KEY (Guardian_ID) REFERENCES yagya_Parent_Guardian(Guardian_ID),
    FOREIGN KEY (Route_ID) REFERENCES yagya_Bus_Route(Route_ID)
);

CREATE TABLE yagya_Attendance (
    Attendance_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (Student_ID) REFERENCES yagya_Student(Student_ID)
);

CREATE TABLE yagya_Exam_Result (
    Result_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Subject_ID INT NOT NULL,
    Exam_Name VARCHAR(100) NOT NULL,
    Marks_Obtained DECIMAL(6, 2) NOT NULL,
    Max_Marks DECIMAL(6, 2) NOT NULL,
    FOREIGN KEY (Student_ID) REFERENCES yagya_Student(Student_ID),
    FOREIGN KEY (Subject_ID) REFERENCES yagya_Subject(Subject_ID)
);

CREATE TABLE yagya_Fee_Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Amount_Paid DECIMAL(10, 2) NOT NULL,
    Payment_Date DATE NOT NULL,
    Fee_Type VARCHAR(50) NOT NULL,
    Payment_Status VARCHAR(20) DEFAULT 'Paid',
    FOREIGN KEY (Student_ID) REFERENCES yagya_Student(Student_ID)
);