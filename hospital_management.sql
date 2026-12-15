CREATE TABLE yagya_Department (
    Dept_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);

CREATE TABLE yagya_Doctor (
    Doctor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_ID INT NOT NULL,
    Name VARCHAR(150) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(150) UNIQUE,
    FOREIGN KEY (Dept_ID) REFERENCES yagya_Department(Dept_ID)
);

CREATE TABLE yagya_Doctor_Specialty (
    Doctor_ID INT,
    Specialty VARCHAR(100),
    PRIMARY KEY (Doctor_ID, Specialty),
    FOREIGN KEY (Doctor_ID) REFERENCES yagya_Doctor(Doctor_ID) ON DELETE CASCADE
);

CREATE TABLE yagya_Ward_Room (
    Room_ID INT PRIMARY KEY AUTO_INCREMENT,
    Room_Number VARCHAR(20) UNIQUE NOT NULL,
    Room_Type VARCHAR(50),
    Capacity INT
);

CREATE TABLE yagya_Nurse (
    Nurse_ID INT PRIMARY KEY AUTO_INCREMENT,
    Dept_ID INT NOT NULL,
    Room_ID INT,
    Name VARCHAR(150) NOT NULL,
    Shift VARCHAR(50),
    FOREIGN KEY (Dept_ID) REFERENCES yagya_Department(Dept_ID),
    FOREIGN KEY (Room_ID) REFERENCES yagya_Ward_Room(Room_ID)
);

CREATE TABLE yagya_Patient (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Room_ID INT,
    Name VARCHAR(150) NOT NULL,
    DOB DATE,
    Gender VARCHAR(20),
    Phone VARCHAR(20),
    Admission_Date DATE,
    FOREIGN KEY (Room_ID) REFERENCES yagya_Ward_Room(Room_ID)
);

CREATE TABLE yagya_Patient_Doctor (
    Patient_ID INT,
    Doctor_ID INT,
    PRIMARY KEY (Patient_ID, Doctor_ID),
    FOREIGN KEY (Patient_ID) REFERENCES yagya_Patient(Patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (Doctor_ID) REFERENCES yagya_Doctor(Doctor_ID) ON DELETE CASCADE
);

CREATE TABLE yagya_Appointment (
    Appointment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Appt_Date DATETIME NOT NULL,
    Status VARCHAR(50) DEFAULT 'Scheduled',
    FOREIGN KEY (Patient_ID) REFERENCES yagya_Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES yagya_Doctor(Doctor_ID)
);

CREATE TABLE yagya_Prescription (
    Prescription_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Presc_Date DATE NOT NULL,
    Notes TEXT,
    FOREIGN KEY (Patient_ID) REFERENCES yagya_Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES yagya_Doctor(Doctor_ID)
);

CREATE TABLE yagya_Medicine (
    Medicine_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Manufacturer VARCHAR(150),
    Unit_Price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE yagya_Prescription_Medicine (
    Prescription_ID INT,
    Medicine_ID INT,
    Dosage VARCHAR(100),
    Duration VARCHAR(100),
    PRIMARY KEY (Prescription_ID, Medicine_ID),
    FOREIGN KEY (Prescription_ID) REFERENCES yagya_Prescription(Prescription_ID) ON DELETE CASCADE,
    FOREIGN KEY (Medicine_ID) REFERENCES yagya_Medicine(Medicine_ID)
);

CREATE TABLE yagya_Lab_Test (
    Test_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Test_Name VARCHAR(150) NOT NULL,
    Test_Date DATE,
    Result TEXT,
    FOREIGN KEY (Patient_ID) REFERENCES yagya_Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES yagya_Doctor(Doctor_ID)
);

CREATE TABLE yagya_Bill (
    Bill_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Bill_Date DATE NOT NULL,
    Payment_Status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (Patient_ID) REFERENCES yagya_Patient(Patient_ID)
);