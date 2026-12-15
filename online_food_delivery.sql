CREATE TABLE yagya_Customer (
    Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20) NOT NULL
);

CREATE TABLE yagya_Customer_Address (
    Address_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Label VARCHAR(50),
    Street VARCHAR(255) NOT NULL,
    City VARCHAR(100) NOT NULL,
    Zip_Code VARCHAR(20),
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID)
);

CREATE TABLE yagya_Restaurant (
    Restaurant_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Phone VARCHAR(20),
    Rating DECIMAL(3, 2) DEFAULT 0.00
);

CREATE TABLE yagya_Menu_Item (
    Item_ID INT PRIMARY KEY AUTO_INCREMENT,
    Restaurant_ID INT NOT NULL,
    Name VARCHAR(150) NOT NULL,
    Description TEXT,
    Price DECIMAL(10, 2) NOT NULL,
    Is_Available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (Restaurant_ID) REFERENCES yagya_Restaurant(Restaurant_ID)
);

CREATE TABLE yagya_Delivery_Rider (
    Rider_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Vehicle_Details VARCHAR(100),
    Status VARCHAR(30) DEFAULT 'Available'
);

CREATE TABLE yagya_Coupon (
    Coupon_ID INT PRIMARY KEY AUTO_INCREMENT,
    Code VARCHAR(30) UNIQUE NOT NULL,
    Discount_Amount DECIMAL(10, 2) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Is_Active BOOLEAN DEFAULT TRUE
);

CREATE TABLE yagya_Order (
    Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Restaurant_ID INT NOT NULL,
    Address_ID INT NOT NULL,
    Rider_ID INT NULL,
    Coupon_ID INT NULL,
    Order_Date DATETIME NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(30) DEFAULT 'Placed',
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID),
    FOREIGN KEY (Restaurant_ID) REFERENCES yagya_Restaurant(Restaurant_ID),
    FOREIGN KEY (Address_ID) REFERENCES yagya_Customer_Address(Address_ID),
    FOREIGN KEY (Rider_ID) REFERENCES yagya_Delivery_Rider(Rider_ID),
    FOREIGN KEY (Coupon_ID) REFERENCES yagya_Coupon(Coupon_ID)
);

CREATE TABLE yagya_Order_Item (
    Order_ID INT,
    Item_ID INT,
    Quantity INT NOT NULL,
    Item_Price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (Order_ID, Item_ID),
    FOREIGN KEY (Order_ID) REFERENCES yagya_Order(Order_ID),
    FOREIGN KEY (Item_ID) REFERENCES yagya_Menu_Item(Item_ID)
);

CREATE TABLE yagya_Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_ID INT UNIQUE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Method VARCHAR(50) NOT NULL,
    Payment_Date DATETIME NOT NULL,
    Status VARCHAR(30) DEFAULT 'Paid',
    FOREIGN KEY (Order_ID) REFERENCES yagya_Order(Order_ID)
);

CREATE TABLE yagya_Rating (
    Rating_ID INT PRIMARY KEY AUTO_INCREMENT,
    Order_ID INT UNIQUE NOT NULL,
    Customer_ID INT NOT NULL,
    Restaurant_Rating INT CHECK (Restaurant_Rating BETWEEN 1 AND 5),
    Rider_Rating INT CHECK (Rider_Rating BETWEEN 1 AND 5),
    Comment TEXT,
    FOREIGN KEY (Order_ID) REFERENCES yagya_Order(Order_ID),
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID)
);