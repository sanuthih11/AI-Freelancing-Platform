-- Review table and 10 sample records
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
