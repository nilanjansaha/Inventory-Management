CREATE PROCEDURE DeleteSalesOrder
    @SalesOrderId INT
AS
BEGIN
    SET NOCOUNT ON;
 
    BEGIN TRANSACTION;
 
    BEGIN TRY
        -- Delete Sales Order Lines
        DELETE FROM SalesOrderLine
        WHERE SalesOrderId = @SalesOrderId;
 
        -- Delete Sales Order
        DELETE FROM SalesOrder
        WHERE SalesOrderId = @SalesOrderId;
 
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;