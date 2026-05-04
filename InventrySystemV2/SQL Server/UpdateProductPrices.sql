CREATE PROCEDURE UpdateProductPrices
    @PercentageIncrease FLOAT
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Complex logic to calculate new prices might be slow
    DECLARE @CurrentDate DATETIMEOFFSET = GETDATE();
 
    BEGIN TRANSACTION;
 
    BEGIN TRY
        -- Update Prices Based on Sales Performance
        UPDATE P
        SET P.DefaultSellingPrice = P.DefaultSellingPrice * (1 + @PercentageIncrease / 100)
        FROM Product P
        JOIN SalesOrderLine SOL ON P.ProductId = SOL.ProductId
        JOIN SalesOrder SO ON SOL.SalesOrderId = SO.SalesOrderId
        WHERE SO.OrderDate >= DATEADD(MONTH, -6, @CurrentDate) -- Last 6 months of sales data
        GROUP BY P.ProductId;
 
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;