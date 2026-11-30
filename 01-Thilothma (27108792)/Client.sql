-CREATE DATABASE FreelancingPlatformDB;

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
ient table and sample records
 
