CREATE TABLE yagya_Book (
    ISBN VARCHAR(20) PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Publisher VARCHAR(150),
    Edition VARCHAR(50),
    Price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE yagya_Book_Author (
    ISBN VARCHAR(20),
    Author_Name VARCHAR(150),
    PRIMARY KEY (ISBN, Author_Name),
    FOREIGN KEY (ISBN) REFERENCES yagya_Book(ISBN) ON DELETE CASCADE
);

CREATE TABLE yagya_Member (
    Member_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

CREATE TABLE yagya_Staff (
    Staff_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Role VARCHAR(100),
    Email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE yagya_Loan (
    Loan_ID INT PRIMARY KEY AUTO_INCREMENT,
    Member_ID INT NOT NULL,
    ISBN VARCHAR(20) NOT NULL,
    Issued_By_Staff_ID INT NOT NULL,
    Received_By_Staff_ID INT NULL,
    Issue_Date DATE NOT NULL,
    Due_Date DATE NOT NULL,
    Return_Date DATE NULL,
    FOREIGN KEY (Member_ID) REFERENCES yagya_Member(Member_ID),
    FOREIGN KEY (ISBN) REFERENCES yagya_Book(ISBN),
    FOREIGN KEY (Issued_By_Staff_ID) REFERENCES yagya_Staff(Staff_ID),
    FOREIGN KEY (Received_By_Staff_ID) REFERENCES yagya_Staff(Staff_ID)
);

CREATE TABLE yagya_Reservation (
    Reservation_ID INT PRIMARY KEY AUTO_INCREMENT,
    Member_ID INT NOT NULL,
    ISBN VARCHAR(20) NOT NULL,
    Reservation_Date DATE NOT NULL,
    Status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (Member_ID) REFERENCES yagya_Member(Member_ID),
    FOREIGN KEY (ISBN) REFERENCES yagya_Book(ISBN)
);

CREATE TABLE yagya_Fine (
    Fine_ID INT PRIMARY KEY AUTO_INCREMENT,
    Loan_ID INT UNIQUE NOT NULL,
    Member_ID INT NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Status VARCHAR(50) DEFAULT 'Unpaid',
    Payment_Date DATE NULL,
    FOREIGN KEY (Loan_ID) REFERENCES yagya_Loan(Loan_ID),
    FOREIGN KEY (Member_ID) REFERENCES yagya_Member(Member_ID)
);