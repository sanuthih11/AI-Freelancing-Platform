-- Stored procedure for Abishek's assigned tasks
USE FreelancingPlatformDB;

CREATE PROCEDURE GetProjectProposals
    @ProjectID INT
AS
BEGIN
    SELECT
        P.ProjectID,
        P.ProjectName,
        PR.ProposalID,
        F.FirstName,
        F.LastName,
        PR.ProposedAmount,
        PR.EstimatedDuration,
        PR.ProposalStatus
    FROM Project P
    INNER JOIN Proposal PR
        ON P.ProjectID = PR.ProjectID
    INNER JOIN Freelancer F
        ON PR.FreelancerID = F.FreelancerID
    WHERE P.ProjectID = @ProjectID;
END;

EXEC GetProjectProposals @ProjectID = 1;
