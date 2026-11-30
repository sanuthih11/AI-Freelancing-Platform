-- Freelancer table and sample records
 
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
