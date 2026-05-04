CREATE PROCEDURE InsertSalesOrder
    @SalesOrderName NVARCHAR(255),
    @BranchId INT,
    @CustomerId INT,
    @OrderDate DATETIMEOFFSET,
    @DeliveryDate DATETIMEOFFSET,
    @CurrencyId INT,
    @CustomerRefNumber NVARCHAR(255),
    @SalesTypeId INT,
    @Remarks NVARCHAR(500),
    @Amount FLOAT,
    @SubTotal FLOAT,
    @Discount FLOAT,
    @Tax FLOAT,
    @Freight FLOAT,
    @Total FLOAT,
    @SalesOrderLines SalesOrderLineType READONLY
AS
BEGIN
    SET NOCOUNT ON;
 
    BEGIN TRANSACTION;
 
    BEGIN TRY
        -- Insert Sales Order
        INSERT INTO SalesOrder (SalesOrderName, BranchId, CustomerId, OrderDate, DeliveryDate, CurrencyId, CustomerRefNumber, SalesTypeId, Remarks, Amount, SubTotal, Discount, Tax, Freight, Total)
        VALUES (@SalesOrderName, @BranchId, @CustomerId, @OrderDate, @DeliveryDate, @CurrencyId, @CustomerRefNumber, @SalesTypeId, @Remarks, @Amount, @SubTotal, @Discount, @Tax, @Freight, @Total);
 
        DECLARE @SalesOrderId INT = SCOPE_IDENTITY();
 
        -- Insert Sales Order Lines
        INSERT INTO SalesOrderLine (SalesOrderId, ProductId, Description, Quantity, Price, Amount, DiscountPercentage, DiscountAmount, SubTotal, TaxPercentage, TaxAmount, Total)
        SELECT @SalesOrderId, ProductId, Description, Quantity, Price, Amount, DiscountPercentage, DiscountAmount, SubTotal, TaxPercentage, TaxAmount, Total
        FROM @SalesOrderLines;
 
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;