CREATE PROCEDURE UpdateSalesOrder
    @SalesOrderId INT,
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
    @Total FLOAT
AS
BEGIN
    SET NOCOUNT ON;
 
    BEGIN TRANSACTION;
 
    BEGIN TRY
        -- Update Sales Order
        UPDATE SalesOrder
        SET SalesOrderName = @SalesOrderName,
            BranchId = @BranchId,
            CustomerId = @CustomerId,
            OrderDate = @OrderDate,
            DeliveryDate = @DeliveryDate,
            CurrencyId = @CurrencyId,
            CustomerRefNumber = @CustomerRefNumber,
            SalesTypeId = @SalesTypeId,
            Remarks = @Remarks,
            Amount = @Amount,
            SubTotal = @SubTotal,
            Discount = @Discount,
            Tax = @Tax,
            Freight = @Freight,
            Total = @Total
        WHERE SalesOrderId = @SalesOrderId;
 
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;