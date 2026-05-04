CREATE PROCEDURE GetSalesOrderDetails
    @SalesOrderId INT
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Inefficient joins and selects could cause performance issues
    SELECT SO.SalesOrderId, SO.SalesOrderName, SO.OrderDate, SOL.ProductId, P.ProductName, P.ProductCode, SOL.Quantity, SOL.Price, SOL.Amount
    FROM SalesOrder SO
    JOIN SalesOrderLine SOL ON SO.SalesOrderId = SOL.SalesOrderId
    JOIN Product P ON SOL.ProductId = P.ProductId
    WHERE SO.SalesOrderId = @SalesOrderId
    -- Suboptimal querying if no proper indexing
    ORDER BY SO.OrderDate DESC;
END;