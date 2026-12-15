CREATE TABLE yagya_Airport (
    Airport_Code CHAR(3) PRIMARY KEY,
    Name VARCHAR(150) NOT NULL,
    City VARCHAR(100) NOT NULL,
    Country VARCHAR(100) NOT NULL
);

CREATE TABLE yagya_Aircraft (
    Aircraft_ID INT PRIMARY KEY AUTO_INCREMENT,
    Model VARCHAR(100) NOT NULL,
    Total_Seats INT NOT NULL
);

CREATE TABLE yagya_Flight (
    Flight_ID INT PRIMARY KEY AUTO_INCREMENT,
    Flight_Number VARCHAR(20) UNIQUE NOT NULL,
    Aircraft_ID INT NOT NULL,
    Origin_Airport_Code CHAR(3) NOT NULL,
    Destination_Airport_Code CHAR(3) NOT NULL,
    Departure_Time DATETIME NOT NULL,
    Arrival_Time DATETIME NOT NULL,
    FOREIGN KEY (Aircraft_ID) REFERENCES yagya_Aircraft(Aircraft_ID),
    FOREIGN KEY (Origin_Airport_Code) REFERENCES yagya_Airport(Airport_Code),
    FOREIGN KEY (Destination_Airport_Code) REFERENCES yagya_Airport(Airport_Code)
);

CREATE TABLE yagya_Passenger (
    Passenger_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Passport_Number VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE yagya_Crew_Member (
    Crew_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(150) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    License_Number VARCHAR(50) UNIQUE
);

CREATE TABLE yagya_Flight_Crew (
    Flight_ID INT,
    Crew_ID INT,
    Assigned_Role VARCHAR(50),
    PRIMARY KEY (Flight_ID, Crew_ID),
    FOREIGN KEY (Flight_ID) REFERENCES yagya_Flight(Flight_ID),
    FOREIGN KEY (Crew_ID) REFERENCES yagya_Crew_Member(Crew_ID)
);

CREATE TABLE yagya_Ticket (
    Ticket_ID INT PRIMARY KEY AUTO_INCREMENT,
    Flight_ID INT NOT NULL,
    Passenger_ID INT NOT NULL,
    Seat_Number VARCHAR(10) NOT NULL,
    Travel_Class VARCHAR(30) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Booking_Status VARCHAR(30) DEFAULT 'Confirmed',
    FOREIGN KEY (Flight_ID) REFERENCES yagya_Flight(Flight_ID),
    FOREIGN KEY (Passenger_ID) REFERENCES yagya_Passenger(Passenger_ID)
);

CREATE TABLE yagya_Baggage (
    Baggage_ID INT PRIMARY KEY AUTO_INCREMENT,
    Ticket_ID INT NOT NULL,
    Tag_Number VARCHAR(50) UNIQUE NOT NULL,
    Weight_Kg DECIMAL(6, 2) NOT NULL,
    FOREIGN KEY (Ticket_ID) REFERENCES yagya_Ticket(Ticket_ID)
);

CREATE TABLE yagya_Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Ticket_ID INT NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Method VARCHAR(50) NOT NULL,
    Payment_Date DATETIME NOT NULL,
    Status VARCHAR(30) DEFAULT 'Paid',
    FOREIGN KEY (Ticket_ID) REFERENCES yagya_Ticket(Ticket_ID)
);