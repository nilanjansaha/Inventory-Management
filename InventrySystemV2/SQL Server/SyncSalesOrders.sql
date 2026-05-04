CREATE PROCEDURE SyncSalesOrders
    @SyncDate DATETIMEOFFSET
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Complex logic involving external data source
    DECLARE @ExternalSystemTable TABLE (
        SalesOrderId INT,
        ExternalData NVARCHAR(MAX)
    );
 
    -- Simulate getting data from an external system
    INSERT INTO @ExternalSystemTable (SalesOrderId, ExternalData)
    SELECT SalesOrderId, 'External data for ' + CAST(SalesOrderId AS NVARCHAR)
    FROM SalesOrder
    WHERE OrderDate >= @SyncDate;
 
    -- Update Sales Orders with external data
    BEGIN TRANSACTION;
 
    BEGIN TRY
        UPDATE SO
        SET SO.ExternalData = EST.ExternalData
        FROM SalesOrder SO
        JOIN @ExternalSystemTable EST ON SO.SalesOrderId = EST.SalesOrderId;
 
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;