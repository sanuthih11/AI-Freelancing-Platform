-- Stored procedure for Payment Report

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
