USE FreelancingPlatformDB;

CREATE TABLE AISkill
(
    SkillID INT IDENTITY(1,1) PRIMARY KEY,
    SkillName VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

INSERT INTO AISkill (SkillName, Description)
VALUES
('Machine Learning', 'Developing systems that learn from data'),
('Deep Learning', 'Using neural networks to solve complex problems'),
('Natural Language Processing', 'Working with human language and text'),
('Computer Vision', 'Teaching computers to understand images'),
('Generative AI', 'Creating new content using artificial intelligence'),
('Data Analytics', 'Analysing data to find useful information'),
('Robotics', 'Developing intelligent robotic systems'),
('Speech Recognition', 'Converting spoken language into text'),
('Predictive Analytics', 'Predicting future outcomes using data'),
('Reinforcement Learning', 'Training models using rewards and penalties');

SELECT * FROM AISkill;
