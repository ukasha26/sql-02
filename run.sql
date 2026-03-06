CREATE TABLE MonthlySales (
     SalespersonName VARCHAR(50) NOT NULL UNIQUE,
     RevenueGenerated Decimal(15,2) NOT NULL
); 

INSERT INTO MonthlySales (SalespersonName, RevenueGenerated) VALUES
('Alice', 1500000.00),
('Bob', 1200000.00),
('Charlie', 100000.00),
('Diana', 600000.00),
('Eve', 300000.00);
SELECT * FROM MonthlySales;

SELECT SalespersonName, RevenueGenerated,
CASE
WHEN RevenueGenerated > 1000000 THEN 'Star Performer'
WHEN RevenueGenerated BETWEEN 500000 AND 1000000 THEN 'Solid'
ELSE 'Needs Improvement' END AS PerformanceStatus  FROM MonthlySales;


