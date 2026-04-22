CREATE DATABASE payment_system;
USE payment_system;

CREATE TABLE Payments(
	payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO Payments
VALUES (1,101,2500000),
(2,102,1500000),
(3,103,1000000),
(4,104,2500000),
(5,105,10000000),
(6,106,22500000),
(7,107,12500000);

SELECT SUM(total_spent)
FROM(
	SELECT student_id, SUM(amount) as total_spent
	FROM Payments
	GROUP BY student_id
	HAVING SUM(amount) > 10000000
) AS vip_rank;