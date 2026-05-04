CREATE PROCEDURE GenerateMonthlySalesReport
    @Month INT,
    @Year INT
AS
BEGIN
    SET NOCOUNT ON;
 
    -- This procedure performs multiple joins and aggregations which may be slow
    SELECT 
        B.BranchName,
        C.CustomerName,
        SUM(SO.Amount) AS TotalSales,
        SUM(SOL.Quantity) AS TotalQuantity,
        COUNT(DISTINCT SO.SalesOrderId) AS NumberOfOrders
    FROM SalesOrder SO
    JOIN Branch B ON SO.BranchId = B.BranchId
    JOIN Customer C ON SO.CustomerId = C.CustomerId
    JOIN SalesOrderLine SOL ON SO.SalesOrderId = SOL.SalesOrderId
    WHERE MONTH(SO.OrderDate) = @Month AND YEAR(SO.OrderDate) = @Year
    GROUP BY B.BranchName, C.CustomerName
    ORDER BY TotalSales DESC;
END;