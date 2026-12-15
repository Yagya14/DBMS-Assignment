CREATE TABLE yagya_Branch (
    Branch_ID INT PRIMARY KEY AUTO_INCREMENT,
    Branch_Name VARCHAR(150) NOT NULL,
    City VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL
);

CREATE TABLE yagya_Room (
    Room_ID INT PRIMARY KEY AUTO_INCREMENT,
    Branch_ID INT NOT NULL,
    Room_Number VARCHAR(20) NOT NULL,
    Room_Type VARCHAR(50) NOT NULL,
    Rate_Per_Night DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(30) DEFAULT 'Available',
    FOREIGN KEY (Branch_ID) REFERENCES yagya_Branch(Branch_ID)
);

CREATE TABLE yagya_Employee (
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Branch_ID INT NOT NULL,
    Name VARCHAR(150) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    FOREIGN KEY (Branch_ID) REFERENCES yagya_Branch(Branch_ID)
);

CREATE TABLE yagya_Guest (
    Guest_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    ID_Proof VARCHAR(100)
);

CREATE TABLE yagya_Reservation (
    Reservation_ID INT PRIMARY KEY AUTO_INCREMENT,
    Guest_ID INT NOT NULL,
    Branch_ID INT NOT NULL,
    Check_In_Date DATE NOT NULL,
    Check_Out_Date DATE NOT NULL,
    Status VARCHAR(30) DEFAULT 'Booked',
    FOREIGN KEY (Guest_ID) REFERENCES yagya_Guest(Guest_ID),
    FOREIGN KEY (Branch_ID) REFERENCES yagya_Branch(Branch_ID)
);

CREATE TABLE yagya_Reservation_Room (
    Reservation_ID INT,
    Room_ID INT,
    PRIMARY KEY (Reservation_ID, Room_ID),
    FOREIGN KEY (Reservation_ID) REFERENCES yagya_Reservation(Reservation_ID),
    FOREIGN KEY (Room_ID) REFERENCES yagya_Room(Room_ID)
);

CREATE TABLE yagya_Service (
    Service_ID INT PRIMARY KEY AUTO_INCREMENT,
    Service_Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE yagya_Service_Usage (
    Usage_ID INT PRIMARY KEY AUTO_INCREMENT,
    Reservation_ID INT NOT NULL,
    Service_ID INT NOT NULL,
    Quantity INT DEFAULT 1,
    Usage_Date DATETIME NOT NULL,
    FOREIGN KEY (Reservation_ID) REFERENCES yagya_Reservation(Reservation_ID),
    FOREIGN KEY (Service_ID) REFERENCES yagya_Service(Service_ID)
);

CREATE TABLE yagya_Invoice (
    Invoice_ID INT PRIMARY KEY AUTO_INCREMENT,
    Reservation_ID INT UNIQUE NOT NULL,
    Invoice_Date DATE NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(30) DEFAULT 'Unpaid',
    FOREIGN KEY (Reservation_ID) REFERENCES yagya_Reservation(Reservation_ID)
);

CREATE TABLE yagya_Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Invoice_ID INT NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Method VARCHAR(50) NOT NULL,
    Payment_Date DATETIME NOT NULL,
    FOREIGN KEY (Invoice_ID) REFERENCES yagya_Invoice(Invoice_ID)
);