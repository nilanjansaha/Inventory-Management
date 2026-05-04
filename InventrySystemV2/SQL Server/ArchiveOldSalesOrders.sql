CREATE PROCEDURE ArchiveOldSalesOrders
    @ArchiveDate DATETIMEOFFSET
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Multiple operations could lead to long execution times
    BEGIN TRANSACTION;
 
    BEGIN TRY
        -- Archive Sales Orders
        INSERT INTO SalesOrderArchive (SalesOrderId, SalesOrderName, BranchId, CustomerId, OrderDate, DeliveryDate, CurrencyId, CustomerRefNumber, SalesTypeId, Remarks, Amount, SubTotal, Discount, Tax, Freight, Total)
        SELECT SalesOrderId, SalesOrderName, BranchId, CustomerId, OrderDate, DeliveryDate, CurrencyId, CustomerRefNumber, SalesTypeId, Remarks, Amount, SubTotal, Discount, Tax, Freight, Total
        FROM SalesOrder
        WHERE OrderDate < @ArchiveDate;
 
        -- Archive Sales Order Lines
        INSERT INTO SalesOrderLineArchive (SalesOrderLineId, SalesOrderId, ProductId, Description, Quantity, Price, Amount, DiscountPercentage, DiscountAmount, SubTotal, TaxPercentage, TaxAmount, Total)
        SELECT SalesOrderLineId, SalesOrderId, ProductId, Description, Quantity, Price, Amount, DiscountPercentage, DiscountAmount, SubTotal, TaxPercentage, TaxAmount, Total
        FROM SalesOrderLine
        WHERE SalesOrderId IN (SELECT SalesOrderId FROM SalesOrder WHERE OrderDate < @ArchiveDate);
 
        -- Delete Old Sales Orders and Lines
        DELETE FROM SalesOrderLine
        WHERE SalesOrderId IN (SELECT SalesOrderId FROM SalesOrder WHERE OrderDate < @ArchiveDate);
 
        DELETE FROM SalesOrder
        WHERE OrderDate < @ArchiveDate;
 
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;