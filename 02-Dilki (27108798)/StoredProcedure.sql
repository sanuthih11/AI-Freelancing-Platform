     CREATE PROCEDURE GetFreelancersBySkill
          @SkillName VARCHAR(100)
AS
BEGIN
   SELECT
       F.FreelancerID,
       F.FirstName,
       F.LastName,
       A.SkillName
   FROM Freelancer F
   INNER JOIN FreelancerSkill FS
        ON F.FreelancerID = FS.FreelancerID
   INNER JOIN AISkill A
        ON FS.SkillID = A.SkillID
   WHERE A.SkillName =@SkillName;
END;

EXEC GetFreelancersBySkill
     @SkillName = 'Machine Learning';

SELECT * FROM AISkill;

SELECT * FROM AIService;

SELECT * FROM FreelancerSkill;

SELECT * FROM FreelancerService;
 
