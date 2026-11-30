SELECT * FROM AISkill;

CREATE TABLE AIService
(
      ServiceID INT IDENTITY(1,1) PRIMARY KEY,
      ServiceName VARCHAR(100) NOT NULL,
      Description VARCHAR(255),
      Price DECIMAL(10,2)
);

INSERT INTO AIService (ServiceName, Description, Price)
VALUES
('AI Chatbot Development', 'Creating intelligent chatbots for businesses', 500.00),
('Machine Learning Development', 'Building machine learning models', 750.00),
('Data Analysis', 'Analysing data to find useful insights', 300.00),
('Computer Vision', 'Developing image recognition systems', 600.00),
('Natural Language Processing', 'Processing and understanding human language', 550.00),
('AI Image Generation', 'Creating images using AI models', 400.00),
('Predictive Analytics', 'Predicting future trends using data', 650.00),
('Speech Recognition', 'Converting speech into text', 350.00),
('AI Automation', 'Automating business tasks using AI', 450.00),
('Recommendation Systems', 'Building personalised recommendation systems', 700.00);

SELECT * FROM AIService;
