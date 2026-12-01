-- Trigger for Payment and Review tasks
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
