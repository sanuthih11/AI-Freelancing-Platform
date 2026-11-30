CREATE DATABASE FreelancingPlatformDB;      -- Thilothma (27108792) 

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

CREATE TABLE AISkill        -- dilki (27108798)
(
    SkillID INT IDENTITY(1,1) PRIMARY KEY,
    SkillName VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

INSERT INTO AISkill (SkillName, Description)
VALUES
('Machine Learning', 'Developing systems that learn from data'),
('Deep Learning', 'Using neural networks to solve complex problems'),
('Natural Language Processing', 'Working with human language and text'),
('Computer Vision', 'Teaching computers to understand images'),
('Generative AI', 'Creating new content using artificial intelligence'),
('Data Analytics', 'Analysing data to find useful information'),
('Robotics', 'Developing intelligent robotic systems'),
('Speech Recognition', 'Converting spoken language into text'),
('Predictive Analytics', 'Predicting future outcomes using data'),
('Reinforcement Learning', 'Training models using rewards and penalties');

SELECT * FROM AISkill;

CREATE TABLE AIService
(
      ServiceID INT IDENTITY(1,1) PRIMARY KEY,
      ServiceName VARCHAR(100) NOT NULL,
      Description VARCHAR(255),
      Price DECIMAL(10,2)
);

INSERT INTO AIService (ServiceName, Description, Price)
VALUES
('AI Chatbot Development', 'Creating intelligent chatbots for businesses', 500.00),
('Machine Learning Development', 'Building machine learning models', 750.00),
('Data Analysis', 'Analysing data to find useful insights', 300.00),
('Computer Vision', 'Developing image recognition systems', 600.00),
('Natural Language Processing', 'Processing and understanding human language', 550.00),
('AI Image Generation', 'Creating images using AI models', 400.00),
('Predictive Analytics', 'Predicting future trends using data', 650.00),
('Speech Recognition', 'Converting speech into text', 350.00),
('AI Automation', 'Automating business tasks using AI', 450.00),
('Recommendation Systems', 'Building personalised recommendation systems', 700.00);



CREATE TABLE FreelancerSkill
(
     FreelancerID INT,
     SkillID INT,
     PRIMARY KEY (FreelancerID, SkillID),
     FOREIGN KEY (FreelancerID) REFERENCES Freelancer(FreelancerID),
     FOREIGN KEY (SkillID) REFERENCES AISkill(SkillID)
);

INSERT INTO FreelancerSkill (FreelancerID, SkillID)
VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 1),
(3, 5),
(4, 6),
(5, 2),
(6, 7),
(7, 8);


CREATE TABLE FreelancerService
(
     FreelancerID INT,
     ServiceID INT,
     PRIMARY KEY (FreelancerID, ServiceID),
     FOREIGN KEY (FreelancerID) REFERENCES Freelancer(FreelancerID),
     FOREIGN KEY (ServiceID) REFERENCES AIService(ServiceID)
);

INSERT INTO FreelancerService (FreelancerID, ServiceID)
VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 7),
(5, 8),
(6, 9),
(7, 10);


     
CREATE PROCEDURE GetFreelancersBySkill
          @SkillName VARCHAR(100)
AS
BEGIN
   SELECT
       F.FreelancerID,
       F.FirstName,
       F.LastName,
       A.SkillName
   FROM Freelancer F
   INNER JOIN FreelancerSkill FS
        ON F.FreelancerID = FS.FreelancerID
   INNER JOIN AISkill A
        ON FS.SkillID = A.SkillID
   WHERE A.SkillName =@SkillName;
END;

EXEC GetFreelancersBySkill
     @SkillName = 'Machine Learning';

SELECT * FROM AISkill;

SELECT * FROM AIService;

SELECT * FROM FreelancerSkill;

SELECT * FROM FreelancerService;

