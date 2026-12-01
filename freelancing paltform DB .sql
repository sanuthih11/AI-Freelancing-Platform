CREATE DATABASE FreelancingPlatformDB;   --thilothma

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

--dilki

CREATE TABLE AISkill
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

SELECT * From AISkill;

SELECT * FROM AIService;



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

SELECT * FROM FreelancerSkill;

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

SELECT * FROM FreelancerService;
     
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

--abhishek

CREATE TABLE Project (
    ProjectID INT PRIMARY KEY,
    ClientID INT NOT NULL,
      ProjectName VARCHAR(150) NOT NULL,
    Description VARCHAR(500),
       Budget DECIMAL(10,2),
    Deadline DATE,
    ProjectStatus VARCHAR(30) DEFAULT 'Open',
     PostedDate DATE DEFAULT GETDATE(),

    FOREIGN KEY (ClientID)
    REFERENCES Client(ClientID)
);

   INSERT INTO Project
 (ProjectID, ClientID, ProjectName, Description, Budget, Deadline, ProjectStatus, PostedDate)
VALUES
(1, 1, 'AI Chatbot Development', 'Develop an AI chatbot for customer support', 1500.00, '2026-12-20', 'Open', '2026-11-01'),
(2, 2, 'Website Development', 'Create a responsive business website', 1000.00, '2026-12-25', 'Open', '2026-11-02'),
(3, 3, 'Mobile App Development', 'Develop an Android mobile application', 2500.00, '2027-01-15', 'Open', '2026-11-03'),
 (4, 4, 'Database Management System', 'Design and develop a database system', 1800.00, '2027-01-10', 'Open', '2026-11-04'),
 (5, 5, 'Machine Learning Model', 'Build a machine learning prediction model', 3000.00, '2027-02-01', 'Open', '2026-11-05'),
 (6, 6, 'E-commerce Website', 'Develop an online shopping platform', 2200.00, '2027-01-20', 'Open', '2026-11-06'),
 (7, 7, 'Data Analysis Project', 'Analyze business sales data', 1200.00, '2026-12-30', 'Open', '2026-11-07'),
(8, 8, 'UI UX Design', 'Design a user-friendly application interface', 900.00, '2027-01-05', 'Open', '2026-11-08'),
 (9, 9, 'Cybersecurity System', 'Develop a basic security monitoring system', 2800.00, '2027-02-10', 'Open', '2026-11-09'),
  (10, 10, 'Cloud Computing Project', 'Build a cloud-based storage application', 2000.00, '2027-01-25', 'Open', '2026-11-10');

CREATE TABLE Proposal (
    ProposalID INT PRIMARY KEY,
      ProjectID INT NOT NULL,
    FreelancerID INT NOT NULL,
    ProposedAmount DECIMAL(10,2),
  CoverLetter VARCHAR(500),
    EstimatedDuration INT,
    ProposalStatus VARCHAR(30) DEFAULT 'Pending',
     SubmittedDate DATE DEFAULT GETDATE(),

    FOREIGN KEY (ProjectID)
    REFERENCES Project(ProjectID),

    FOREIGN KEY (FreelancerID)
    REFERENCES Freelancer(FreelancerID)
);

INSERT INTO Proposal
   (ProposalID, ProjectID, FreelancerID, ProposedAmount, CoverLetter, EstimatedDuration, ProposalStatus, SubmittedDate)
VALUES
(1, 1, 1, 1400.00, 'I have experience in AI development.', 20, 'Pending', '2026-11-11'),
  (2, 2, 2, 950.00, 'I can develop a responsive website.', 15, 'Pending', '2026-11-12'),
(3, 3, 3, 2300.00, 'I have experience in mobile applications.', 30, 'Pending', '2026-11-13'),
(4, 4, 4, 1700.00, 'I can design and manage databases.', 25, 'Pending', '2026-11-14'),
 (5, 5, 5, 2800.00, 'I have machine learning experience.', 35, 'Pending', '2026-11-15'),
 (6, 6, 6, 2100.00, 'I can build an e-commerce platform.', 28, 'Pending', '2026-11-16'),
 (7, 7, 7, 1100.00, 'I have data analysis skills.', 18, 'Pending', '2026-11-17'),
 (8, 8, 8, 850.00, 'I can create modern UI UX designs.', 12, 'Pending', '2026-11-18'),
 (9, 9, 9, 2600.00, 'I have cybersecurity knowledge.', 32, 'Pending', '2026-11-19'),
(10, 10, 10, 1900.00, 'I can develop cloud applications.', 25, 'Pending', '2026-11-20');

CREATE PROCEDURE GetProjectProposals
    @ProjectID INT
AS
 BEGIN
    SELECT
        P.ProjectID,
        P.ProjectName,
        PR.ProposalID,
        F.FirstName,
        F.LastName,
        PR.ProposedAmount,
        PR.EstimatedDuration,
        PR.ProposalStatus
    FROM Project P
    INNER JOIN Proposal PR
        ON P.ProjectID = PR.ProjectID
    INNER JOIN Freelancer F
        ON PR.FreelancerID = F.FreelancerID
    WHERE P.ProjectID = @ProjectID;
END;

SELECT * FROM Project;

   SELECT * FROM Proposal;

EXEC GetProjectProposals @ProjectID = 1;

--udheera

CREATE TABLE Assignment (
    AssignmentID INT PRIMARY KEY,
       ProjectID INT NOT NULL,
    FreelancerID INT NOT NULL,
    AssignedDate DATE DEFAULT GETDATE(),
       StartDate DATE,
    EndDate DATE,
    AgreedAmount DECIMAL(10,2),
    AssignmentStatus VARCHAR(30) DEFAULT 'Active',

    FOREIGN KEY (ProjectID)
        REFERENCES Project(ProjectID),

    FOREIGN KEY (FreelancerID)
        REFERENCES Freelancer(FreelancerID)
);

INSERT INTO Assignment
    (AssignmentID, ProjectID, FreelancerID, AssignedDate, StartDate, EndDate, AgreedAmount, AssignmentStatus)
VALUES
(1, 1, 1, '2026-11-21', '2026-11-22', '2026-12-20', 1400.00, 'Active'),
 (2, 2, 2, '2026-11-21', '2026-11-23', '2026-12-25', 950.00, 'Active'),
  (3, 3, 3, '2026-11-22', '2026-11-24', '2027-01-15', 2300.00, 'Active'),
(4, 4, 4, '2026-11-22', '2026-11-25', '2027-01-10', 1700.00, 'Active'),
(5, 5, 5, '2026-11-23', '2026-11-26', '2027-02-01', 2800.00, 'Active'),
(6, 6, 6, '2026-11-23', '2026-11-27', '2027-01-20', 2100.00, 'Active'),
 (7, 7, 7, '2026-11-24', '2026-11-28', '2026-12-30', 1100.00, 'Active'),
 (8, 8, 8, '2026-11-24', '2026-11-29', '2027-01-05', 850.00, 'Active'),
(9, 9, 9, '2026-11-25', '2026-11-30', '2027-02-10', 2600.00, 'Active'),
(10, 10, 10, '2026-11-25', '2026-12-01', '2027-01-25', 1900.00, 'Active');

SELECT * FROM Assignment;

CREATE TRIGGER trg_UpdateProjectStatus
ON Assignment
AFTER INSERT
AS
BEGIN
    UPDATE Project
    SET ProjectStatus = 'In Progress'
    WHERE ProjectID IN (
        SELECT ProjectID
        FROM inserted
    );
END;



CREATE FUNCTION CalculatePlatformCommission
(
    @AgreedAmount DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @AgreedAmount * 0.10;
END;


SELECT dbo.CalculatePlatformCommission(1400.00)
AS PlatformCommission;

SELECT
    AssignmentID,
      ProjectID,
    FreelancerID,
    AgreedAmount,
    dbo.CalculatePlatformCommission(AgreedAmount)
        AS PlatformCommission,
    AgreedAmount - dbo.CalculatePlatformCommission(AgreedAmount)
        AS FreelancerAmount
FROM Assignment;



CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    AssignmentID INT NOT NULL,
     Amount DECIMAL(10,2) CHECK (Amount > 0),
    PaymentDate DATE DEFAULT GETDATE(),
     PaymentMethod VARCHAR(30),
    PaymentStatus VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (AssignmentID)
        REFERENCES Assignment(AssignmentID)
);

INSERT INTO Payment
(PaymentID, AssignmentID, Amount, PaymentDate, PaymentMethod, PaymentStatus)
VALUES
(1, 1, 700.00, '2026-11-22', 'Bank Transfer', 'Completed'),
( 2, 2, 475.00, '2026-11-23', 'Credit Card', 'Completed'),
(3, 3, 1150.00, '2026-11-24', 'Bank Transfer', 'Completed'),
 (4, 4, 850.00, '2026-11-25', 'PayPal', 'Completed'),
 (5, 5, 1400.00, '2026-11-26', 'Bank Transfer', 'Completed'),
(6, 6, 1050.00, '2026-11-27', 'Credit Card', 'Pending'),
(7, 7, 550.00, '2026-11-28', 'PayPal', 'Completed'),
 (8, 8, 425.00, '2026-11-29', 'Credit Card', 'Completed'),
 (9, 9, 1300.00, '2026-11-30', 'Bank Transfer', 'Pending'),
(10, 10, 950.00, '2026-12-01', 'PayPal', 'Completed');

SELECT * FROM Payment;

CREATE TABLE Review (
    ReviewID INT PRIMARY KEY,
    ProjectID INT NOT NULL,
    FreelancerID INT NOT NULL,
    ReviewedBy VARCHAR(20),
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment VARCHAR(300),
    ReviewDate DATE DEFAULT GETDATE(),

    FOREIGN KEY (ProjectID)
        REFERENCES Project(ProjectID),

    FOREIGN KEY (FreelancerID)
        REFERENCES Freelancer(FreelancerID)
);

 INSERT INTO Review
(ReviewID, ProjectID, FreelancerID, ReviewedBy, Rating, Comment, ReviewDate)
VALUES
(1, 1, 1, 'Client', 5, 'Very good work on the chatbot.', '2026-11-26'),
 (2, 2, 2, 'Client', 4, 'Website looks nice and was delivered on time.', '2026-11-27'),
 (3, 3, 3, 'Client', 4, 'Good communication during the project.', '2026-11-28'),
(4, 4, 4, 'Client', 5, 'Database design was very clean.', '2026-11-28'),
 (5, 5, 5, 'Client', 3, 'Model works but needed some corrections.', '2026-11-29'),
(6, 6, 6, 'Client', 4, 'Professional and easy to work with.', '2026-11-29'),
(7, 7, 7, 'Client', 5, 'Analysis report was clear and useful.', '2026-11-30'),
(8, 8, 8, 'Client', 4, 'Nice UI designs, small delay in sending them.', '2026-11-30'),
(9, 1, 1, 'Freelancer', 5, 'Client gave clear requirements and paid on time.', '2026-12-01'),
(10, 3, 3, 'Freelancer', 4, 'Good client, a few late replies.', '2026-12-01');

SELECT * FROM Review;

 CREATE TRIGGER trg_CompleteOnFullPayment
 ON Payment
AFTER INSERT
AS
BEGIN
    UPDATE Assignment
    SET AssignmentStatus = 'Completed'
    WHERE AssignmentID IN (SELECT AssignmentID FROM inserted)
    AND AgreedAmount <= (
        SELECT SUM(P.Amount)
        FROM Payment P
        WHERE P.AssignmentID = Assignment.AssignmentID
        AND P.PaymentStatus = 'Completed'
    );

    UPDATE Project
    SET ProjectStatus = 'Completed'
    WHERE ProjectID IN (
        SELECT ProjectID
        FROM Assignment
        WHERE AssignmentStatus = 'Completed'
        AND AssignmentID IN (SELECT AssignmentID FROM inserted)
    );
END;
    UPDATE Project
    SET ProjectStatus = 'Completed'
    WHERE ProjectID IN (
        SELECT ProjectID
        FROM Assignment
        WHERE AssignmentStatus = 'Completed'
        AND AssignmentID IN (SELECT AssignmentID FROM inserted)
    );


CREATE FUNCTION CalculateFreelancerRating
(
    @FreelancerID INT
)
RETURNS DECIMAL(3,2)
AS
BEGIN
    DECLARE @AvgRating DECIMAL(3,2);

    SELECT @AvgRating = AVG(CAST(Rating AS DECIMAL(3,2)))
    FROM Review
    WHERE FreelancerID = @FreelancerID
    AND ReviewedBy = 'Client';

    RETURN ISNULL(@AvgRating, 0);
END;

SELECT dbo.CalculateFreelancerRating(1) AS AverageRating;

SELECT
    FreelancerID,
    FirstName,
    LastName,
    dbo.CalculateFreelancerRating(FreelancerID) AS AverageRating
FROM Freelancer;


--sanuthi
CREATE TABLE ProjectSkill
(
    ProjectID INT,
    SkillID INT,
    PRIMARY KEY (ProjectID, SkillID),
    FOREIGN KEY (ProjectID) REFERENCES Project(ProjectID),
    FOREIGN KEY (SkillID) REFERENCES AISkill(SkillID)
);

INSERT INTO ProjectSkill (ProjectID, SkillID)
VALUES
(1, 3),
(1, 5),
(2, 6),
(3, 7),
(4, 6),
(5, 1),
(5, 9),
(6, 6),
(7, 9),
(8, 4);



CREATE VIEW View_ProjectSkills
AS
SELECT
    P.ProjectID,
    P.ProjectName,
    A.SkillID,
    A.SkillName,
    A.Description AS SkillDescription
FROM Project P
INNER JOIN ProjectSkill PS
    ON P.ProjectID = PS.ProjectID
INNER JOIN AISkill A
    ON PS.SkillID = A.SkillID;


CREATE VIEW View_FreelancerPaymentSummary
AS
SELECT
    F.FreelancerID,
    F.FirstName,
    F.LastName,
    A.AssignmentID,
    A.AgreedAmount,
    ISNULL(
        (SELECT SUM(P.Amount)
         FROM Payment P
         WHERE P.AssignmentID = A.AssignmentID
         AND P.PaymentStatus = 'Completed'),
        0
    ) AS TotalPaid,
    A.AgreedAmount - ISNULL(
        (SELECT SUM(P.Amount)
         FROM Payment P
         WHERE P.AssignmentID = A.AssignmentID
         AND P.PaymentStatus = 'Completed'),
        0
    ) AS RemainingAmount
FROM Freelancer F
INNER JOIN Assignment A
    ON F.FreelancerID = A.FreelancerID;



CREATE PROCEDURE GetPaymentReport
AS
BEGIN
    SELECT
        Payment.PaymentID,
         Payment.Amount,
         Payment.PaymentDate,
        Payment.PaymentMethod,
         Payment.PaymentStatus,
        Project.ProjectName,
        Client.ClientName,
          Freelancer.FirstName,
        Freelancer.LastName
    FROM Payment
     INNER JOIN Assignment
        ON Payment.AssignmentID = Assignment.AssignmentID
    INNER JOIN Project
        ON Assignment.ProjectID = Project.ProjectID
   INNER JOIN Client
        ON Project.ClientID = Client.ClientID
      INNER JOIN Freelancer
            ON Assignment.FreelancerID = Freelancer.FreelancerID;
END;

  EXEC GetPaymentReport;

SELECT *   FROM ProjectSkill;

  SELECT * FROM View_ProjectSkills;
        SELECT * FROM View_FreelancerPaymentSummary;

