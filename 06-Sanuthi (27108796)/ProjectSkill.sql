-- ProjectSkill table and 10 sample records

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

SELECT * FROM ProjectSkill;
