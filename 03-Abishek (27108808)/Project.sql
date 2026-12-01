-- Project table and 10 sample records
USE FreelancingPlatformDB;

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

SELECT * FROM Project;
