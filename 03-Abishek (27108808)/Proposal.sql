-- Proposal table and 10 sample record
USE FreelancingPlatformDB;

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

SELECT * FROM Proposal;
