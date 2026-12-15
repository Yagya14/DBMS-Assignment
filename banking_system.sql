CREATE TABLE yagya_Branch (
    Branch_ID INT PRIMARY KEY AUTO_INCREMENT,
    Branch_Name VARCHAR(150) NOT NULL,
    IFSC_Or_Code VARCHAR(30) UNIQUE NOT NULL,
    Address VARCHAR(255) NOT NULL
);

CREATE TABLE yagya_Employee (
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Branch_ID INT NOT NULL,
    Name VARCHAR(150) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    FOREIGN KEY (Branch_ID) REFERENCES yagya_Branch(Branch_ID)
);

CREATE TABLE yagya_Customer (
    Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(255)
);

CREATE TABLE yagya_Account (
    Account_ID INT PRIMARY KEY AUTO_INCREMENT,
    Branch_ID INT NOT NULL,
    Account_Number VARCHAR(30) UNIQUE NOT NULL,
    Account_Type VARCHAR(30) NOT NULL,
    Balance DECIMAL(14, 2) DEFAULT 0.00,
    Opened_Date DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (Branch_ID) REFERENCES yagya_Branch(Branch_ID)
);

CREATE TABLE yagya_Customer_Account (
    Customer_ID INT,
    Account_ID INT,
    Holder_Role VARCHAR(30) DEFAULT 'Primary',
    PRIMARY KEY (Customer_ID, Account_ID),
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID),
    FOREIGN KEY (Account_ID) REFERENCES yagya_Account(Account_ID)
);

CREATE TABLE yagya_Transaction (
    Transaction_ID INT PRIMARY KEY AUTO_INCREMENT,
    Account_ID INT NOT NULL,
    Transaction_Type VARCHAR(20) NOT NULL,
    Amount DECIMAL(14, 2) NOT NULL,
    Transaction_Date DATETIME NOT NULL,
    Target_Account_ID INT NULL,
    FOREIGN KEY (Account_ID) REFERENCES yagya_Account(Account_ID),
    FOREIGN KEY (Target_Account_ID) REFERENCES yagya_Account(Account_ID)
);

CREATE TABLE yagya_Card (
    Card_ID INT PRIMARY KEY AUTO_INCREMENT,
    Account_ID INT NOT NULL,
    Customer_ID INT NOT NULL,
    Card_Number VARCHAR(25) UNIQUE NOT NULL,
    Card_Type VARCHAR(20) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (Account_ID) REFERENCES yagya_Account(Account_ID),
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID)
);

CREATE TABLE yagya_Loan (
    Loan_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Branch_ID INT NOT NULL,
    Loan_Type VARCHAR(50) NOT NULL,
    Principal_Amount DECIMAL(14, 2) NOT NULL,
    Interest_Rate DECIMAL(5, 2) NOT NULL,
    Start_Date DATE NOT NULL,
    Status VARCHAR(30) DEFAULT 'Active',
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID),
    FOREIGN KEY (Branch_ID) REFERENCES yagya_Branch(Branch_ID)
);

CREATE TABLE yagya_Loan_Guarantor (
    Loan_ID INT,
    Guarantor_Customer_ID INT,
    PRIMARY KEY (Loan_ID, Guarantor_Customer_ID),
    FOREIGN KEY (Loan_ID) REFERENCES yagya_Loan(Loan_ID),
    FOREIGN KEY (Guarantor_Customer_ID) REFERENCES yagya_Customer(Customer_ID)
);

CREATE TABLE yagya_Repayment_Schedule (
    Schedule_ID INT PRIMARY KEY AUTO_INCREMENT,
    Loan_ID INT NOT NULL,
    Installment_Number INT NOT NULL,
    Due_Date DATE NOT NULL,
    Due_Amount DECIMAL(12, 2) NOT NULL,
    Paid_Amount DECIMAL(12, 2) DEFAULT 0.00,
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (Loan_ID) REFERENCES yagya_Loan(Loan_ID)
);