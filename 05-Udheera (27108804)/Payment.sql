-- Payment table and 10 sample records
USE FreelancingPlatformDB;

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    AssignmentID INT NOT NULL,
    Amount DECIMAL(10,2) CHECK (Amount > 0),
    PaymentDate DATE DEFAULT GETDATE(),
    PaymentMethod VARCHAR(30),
    PaymentStatus VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (AssignmentID)
        REFERENCES Assignment(AssignmentID)
);

INSERT INTO Payment
(PaymentID, AssignmentID, Amount, PaymentDate, PaymentMethod, PaymentStatus)
VALUES
(1, 1, 700.00, '2026-11-22', 'Bank Transfer', 'Completed'),
(2, 2, 475.00, '2026-11-23', 'Credit Card', 'Completed'),
(3, 3, 1150.00, '2026-11-24', 'Bank Transfer', 'Completed'),
(4, 4, 850.00, '2026-11-25', 'PayPal', 'Completed'),
(5, 5, 1400.00, '2026-11-26', 'Bank Transfer', 'Completed'),
(6, 6, 1050.00, '2026-11-27', 'Credit Card', 'Pending'),
(7, 7, 550.00, '2026-11-28', 'PayPal', 'Completed'),
(8, 8, 425.00, '2026-11-29', 'Credit Card', 'Completed'),
(9, 9, 1300.00, '2026-11-30', 'Bank Transfer', 'Pending'),
(10, 10, 950.00, '2026-12-01', 'PayPal', 'Completed');

SELECT * FROM Payment;
