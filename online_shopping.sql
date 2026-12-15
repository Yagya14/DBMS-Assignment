CREATE TABLE yagya_Customer (
    Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Password VARCHAR(255) NOT NULL
);

CREATE TABLE yagya_Address (
    Address_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Street VARCHAR(255) NOT NULL,
    City VARCHAR(100) NOT NULL,
    State VARCHAR(100),
    Zip VARCHAR(20) NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID) ON DELETE CASCADE
);

CREATE TABLE yagya_Category (
    Category_ID INT PRIMARY KEY AUTO_INCREMENT,
    Category_Name VARCHAR(100) NOT NULL,
    Description TEXT
);

CREATE TABLE yagya_Seller (
    Seller_ID INT PRIMARY KEY AUTO_INCREMENT,
    Seller_Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE yagya_Product (
    Product_ID INT PRIMARY KEY AUTO_INCREMENT,
    Category_ID INT NOT NULL,
    Seller_ID INT NOT NULL,
    Name VARCHAR(200) NOT NULL,
    Description TEXT,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT DEFAULT 0,
    FOREIGN KEY (Category_ID) REFERENCES yagya_Category(Category_ID),
    FOREIGN KEY (Seller_ID) REFERENCES yagya_Seller(Seller_ID)
);

CREATE TABLE yagya_Order (
    Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Address_ID INT NOT NULL,
    Order_Date DATETIME NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID),
    FOREIGN KEY (Address_ID) REFERENCES yagya_Address(Address_ID)
);

CREATE TABLE yagya_Order_Item (
    Order_ID INT,
    Product_ID INT,
    Quantity INT NOT NULL,
    Unit_Price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES yagya_Order(Order_ID) ON DELETE CASCADE,
    FOREIGN KEY (Product_ID) REFERENCES yagya_Product(Product_ID)
);

CREATE TABLE yagya_Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_ID INT UNIQUE NOT NULL,
    Payment_Date DATETIME NOT NULL,
    Payment_Method VARCHAR(50) NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(50) DEFAULT 'Completed',
    FOREIGN KEY (Order_ID) REFERENCES yagya_Order(Order_ID)
);

CREATE TABLE yagya_Review (
    Review_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment TEXT,
    Review_Date DATE NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID),
    FOREIGN KEY (Product_ID) REFERENCES yagya_Product(Product_ID)
);