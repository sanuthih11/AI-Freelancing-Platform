-- Assignment table and 10 sample records
USE FreelancingPlatformDB;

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
