CREATE TABLE FreelancerService
(
     FreelancerID INT,
     ServiceID INT,
     PRIMARY KEY (FreelancerID, ServiceID),
       FOREIGN KEY (FreelancerID) REFERENCES Freelancer(FreelancerID),
     FOREIGN KEY (ServiceID) REFERENCES AIService(ServiceID)
);

INSERT INTO FreelancerService (FreelancerID, ServiceID)
  VALUES
 (1, 1),
(1, 2),
(2, 3),
 (2, 4),
(3, 5),
(3, 6),
 (4, 7),
 (5, 8),
(6, 9),
(7, 10);

SELECT * FROM FreelancerService;
