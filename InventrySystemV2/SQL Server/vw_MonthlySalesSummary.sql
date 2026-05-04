CREATE VIEW vw_MonthlySalesSummary
AS
SELECT
    B.BranchId,
    B.BranchName,
    SUM(SO.Amount) AS TotalSales,
    COUNT(SO.SalesOrderId) AS NumberOfOrders
FROM SalesOrder SO
JOIN Branch B ON SO.BranchId = B.BranchId
WHERE SO.OrderDate >= DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE()), 0) -- Start of current month
  AND SO.OrderDate < DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE()) + 1, 0) -- Start of next month
GROUP BY B.BranchId, B.BranchName;