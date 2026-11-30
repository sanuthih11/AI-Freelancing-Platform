SELECT * FROM Freelancer;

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
