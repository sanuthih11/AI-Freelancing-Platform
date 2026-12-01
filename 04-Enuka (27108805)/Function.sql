-- Function for Assignment table
USE FreelancingPlatformDB;

CREATE FUNCTION CalculatePlatformCommission
(
    @AgreedAmount DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @AgreedAmount * 0.10;
END;
