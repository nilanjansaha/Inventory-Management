CREATE VIEW vw_SalesOrderDetails
AS
SELECT 
    SO.SalesOrderId,
    SO.SalesOrderName,
    SO.OrderDate,
    SO.DeliveryDate,
    SO.CustomerId,
    C.CustomerName,
    SO.BranchId,
    B.BranchName,
    SO.CurrencyId,
    CUR.CurrencyCode,
    SOL.ProductId,
    P.ProductName,
    P.ProductCode,
    SOL.Quantity,
    SOL.Price,
    SOL.Amount AS LineAmount,
    SOL.DiscountPercentage,
    SOL.DiscountAmount,
    SOL.SubTotal,
    SOL.TaxPercentage,
    SOL.TaxAmount,
    SOL.Total AS LineTotal
FROM SalesOrder SO
JOIN SalesOrderLine SOL ON SO.SalesOrderId = SOL.SalesOrderId
JOIN Customer C ON SO.CustomerId = C.CustomerId
JOIN Branch B ON SO.BranchId = B.BranchId
JOIN Product P ON SOL.ProductId = P.ProductId
JOIN Currency CUR ON SO.CurrencyId = CUR.CurrencyId;