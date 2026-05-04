CREATE PROCEDURE GetSalesOrdersWithDetails
    @StartDate DATETIMEOFFSET,
    @EndDate DATETIMEOFFSET
AS
BEGIN
    SET NOCOUNT ON;
 
    SELECT
        SO.SalesOrderId,
        SO.SalesOrderName,
        SO.BranchId,
        SO.CustomerId,
        SO.OrderDate,
        SO.DeliveryDate,
        SO.CurrencyId,
        SO.CustomerRefNumber,
        SO.SalesTypeId,
        SO.Remarks,
        SO.Amount,
        SO.SubTotal,
        SO.Discount,
        SO.Tax,
        SO.Freight,
        SO.Total,
        SOL.SalesOrderLineId,
        SOL.ProductId,
        SOL.Description AS LineDescription,
        SOL.Quantity,
        SOL.Price,
        SOL.Amount AS LineAmount,
        SOL.DiscountPercentage,
        SOL.DiscountAmount,
        SOL.SubTotal AS LineSubTotal,
        SOL.TaxPercentage,
        SOL.TaxAmount,
        SOL.Total AS LineTotal
    FROM SalesOrder SO
    JOIN SalesOrderLine SOL ON SO.SalesOrderId = SOL.SalesOrderId
    WHERE SO.OrderDate BETWEEN @StartDate AND @EndDate;
END;