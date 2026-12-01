-- Trigger for Assignment table
USE FreelancingPlatformDB;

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
