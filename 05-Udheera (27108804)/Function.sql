-- Function for Payment and Review tasks
CREATE FUNCTION CalculateFreelancerRating
(
    @FreelancerID INT
)
RETURNS DECIMAL(3,2)
AS
BEGIN
    DECLARE @AvgRating DECIMAL(3,2);

    SELECT @AvgRating = AVG(CAST(Rating AS DECIMAL(3,2)))
    FROM Review
    WHERE FreelancerID = @FreelancerID
    AND ReviewedBy = 'Client';

    RETURN ISNULL(@AvgRating, 0);
END;
