CREATE TABLE yagya_Theatre (
    Theatre_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    City VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL
);

CREATE TABLE yagya_Screen (
    Screen_ID INT PRIMARY KEY AUTO_INCREMENT,
    Theatre_ID INT NOT NULL,
    Screen_Name VARCHAR(50) NOT NULL,
    Total_Seats INT NOT NULL,
    FOREIGN KEY (Theatre_ID) REFERENCES yagya_Theatre(Theatre_ID)
);

CREATE TABLE yagya_Seat (
    Seat_ID INT PRIMARY KEY AUTO_INCREMENT,
    Screen_ID INT NOT NULL,
    Seat_Row VARCHAR(10) NOT NULL,
    Seat_Number INT NOT NULL,
    Seat_Category VARCHAR(30) NOT NULL,
    FOREIGN KEY (Screen_ID) REFERENCES yagya_Screen(Screen_ID)
);

CREATE TABLE yagya_Movie (
    Movie_ID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(200) NOT NULL,
    Genre VARCHAR(100),
    Language VARCHAR(50),
    Duration_Minutes INT NOT NULL,
    Cast_List TEXT
);

CREATE TABLE yagya_Show (
    Show_ID INT PRIMARY KEY AUTO_INCREMENT,
    Movie_ID INT NOT NULL,
    Screen_ID INT NOT NULL,
    Show_Date DATE NOT NULL,
    Show_Time TIME NOT NULL,
    Base_Ticket_Price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (Movie_ID) REFERENCES yagya_Movie(Movie_ID),
    FOREIGN KEY (Screen_ID) REFERENCES yagya_Screen(Screen_ID)
);

CREATE TABLE yagya_Customer (
    Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE yagya_Offer (
    Offer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Offer_Code VARCHAR(30) UNIQUE NOT NULL,
    Discount_Amount DECIMAL(10, 2) NOT NULL,
    Valid_Until DATE NOT NULL
);

CREATE TABLE yagya_Food_Combo (
    Combo_ID INT PRIMARY KEY AUTO_INCREMENT,
    Combo_Name VARCHAR(150) NOT NULL,
    Description VARCHAR(255),
    Price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE yagya_Booking (
    Booking_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_ID INT NOT NULL,
    Show_ID INT NOT NULL,
    Offer_ID INT NULL,
    Booking_Date DATETIME NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(30) DEFAULT 'Confirmed',
    FOREIGN KEY (Customer_ID) REFERENCES yagya_Customer(Customer_ID),
    FOREIGN KEY (Show_ID) REFERENCES yagya_Show(Show_ID),
    FOREIGN KEY (Offer_ID) REFERENCES yagya_Offer(Offer_ID)
);

CREATE TABLE yagya_Booking_Seat (
    Booking_ID INT,
    Seat_ID INT,
    Ticket_Price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (Booking_ID, Seat_ID),
    FOREIGN KEY (Booking_ID) REFERENCES yagya_Booking(Booking_ID),
    FOREIGN KEY (Seat_ID) REFERENCES yagya_Seat(Seat_ID)
);

CREATE TABLE yagya_Booking_Combo (
    Booking_ID INT,
    Combo_ID INT,
    Quantity INT DEFAULT 1,
    PRIMARY KEY (Booking_ID, Combo_ID),
    FOREIGN KEY (Booking_ID) REFERENCES yagya_Booking(Booking_ID),
    FOREIGN KEY (Combo_ID) REFERENCES yagya_Food_Combo(Combo_ID)
);

CREATE TABLE yagya_Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Booking_ID INT UNIQUE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Channel VARCHAR(30) NOT NULL,
    Payment_Date DATETIME NOT NULL,
    Status VARCHAR(30) DEFAULT 'Paid',
    FOREIGN KEY (Booking_ID) REFERENCES yagya_Booking(Booking_ID)
);