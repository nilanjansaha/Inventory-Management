CREATE PROCEDURE GetTotalSalesByBranch
    @BranchId INT
AS
BEGIN
    SET NOCOUNT ON;
 
    SELECT
        B.BranchName,
        SUM(SO.Total) AS TotalSales
    FROM SalesOrder SO
    JOIN Branch B ON SO.BranchId = B.BranchId
    WHERE SO.OrderDate >= DATEADD(MONTH, -1, GETDATE())
    GROUP BY B.BranchName;
END;