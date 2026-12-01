-- Two SQL views for AI Freelancing Platform
--1.View 01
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

SELECT * FROM View_ProjectSkills;

--2.View 02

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

SELECT * FROM View_FreelancerPaymentSummary;

