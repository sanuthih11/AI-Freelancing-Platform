CREATE DATABASE FreelancingPlatformDB;      -- 27108792 

USE FreelancingPlatformDB;



CREATE TABLE Freelancer (
    FreelancerID INT PRIMARY KEY,
     FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Country VARCHAR(50),
    ExperienceYears INT,
    HourlyRate DECIMAL(10,2),
    Availability VARCHAR(20)
);



INSERT INTO Freelancer
VALUES
(1, 'Kasun', 'Perera', 'kasun@gmail.com', '0771234567', 'Sri Lanka', 3, 25.00, 'Available'),
(2, 'Amara', 'Silva', 'amara@gmail.com', '0772345678', 'Sri Lanka', 2, 20.00, 'Available'),
(3, 'John', 'Smith', 'john@gmail.com', '0713456789', 'UK', 5, 45.00, 'Busy'),
(4, 'Sarah', 'Brown', 'sarah@gmail.com', '0724567890', 'Australia', 4, 40.00, 'Available'),
(5, 'Nimal', 'Fernando', 'nimal@gmail.com', '0755678901', 'Sri Lanka', 1, 15.00, 'Available'),
(6, 'David', 'Wilson', 'david@gmail.com', '0766789012', 'USA', 6, 60.00, 'Busy'),
(7, 'Tharushi', 'Jayasinghe', 'tharushi@gmail.com', '0777890123', 'Sri Lanka', 3, 30.00, 'Available'),
(8, 'Emma', 'Taylor', 'emma@gmail.com', '0788901234', 'Canada', 4, 35.00, 'Unavailable'),
(9, 'Ravindu', 'Kumara', 'ravindu@gmail.com', '0709012345', 'Sri Lanka', 2, 22.00, 'Available'),
(10, 'Michael', 'Clark', 'michael@gmail.com', '0710123456', 'USA', 7, 70.00, 'Busy');



CREATE TABLE Client (
    ClientID INT PRIMARY KEY,
    ClientName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Country VARCHAR(50),
    ClientType VARCHAR(30),
    RegistrationDate DATE
);

INSERT INTO Client
VALUES
(1, 'ABC Technologies', 'abc@gmail.com', '0771111111', 'Sri Lanka', 'Organisation', '2026-01-10'),
(2, 'John Williams', 'johnw@gmail.com', '0772222222', 'USA', 'Individual', '2026-01-15'),
(3, 'Tech Solutions Ltd', 'tech@gmail.com', '0773333333', 'UK', 'Organisation', '2026-02-01'),
(4, 'Sarah Johnson', 'sarahj@gmail.com', '0774444444', 'Australia', 'Individual', '2026-02-12'),
(5, 'Global AI Systems', 'global@gmail.com', '0775555555', 'Canada', 'Organisation', '2026-03-05'),
(6, 'Nuwan Perera', 'nuwan@gmail.com', '0776666666', 'Sri Lanka', 'Individual', '2026-03-15'),
(7, 'FutureTech Solutions', 'future@gmail.com', '0777777777', 'Sri Lanka', 'Organisation', '2026-04-02'),
(8, 'David Miller', 'davidm@gmail.com', '0778888888', 'USA', 'Individual', '2026-04-18'),
(9, 'Innovate AI Ltd', 'innovate@gmail.com', '0779999999', 'UK', 'Organisation', '2026-05-10'),
(10, 'Emma Wilson', 'emmaw@gmail.com', '0770000000', 'Australia', 'Individual', '2026-05-20');

SELECT * FROM Freelancer;

SELECT * FROM Client;

--27108798
