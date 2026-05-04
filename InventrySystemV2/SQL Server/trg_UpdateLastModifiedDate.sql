CREATE TRIGGER trg_UpdateLastModifiedDate
ON SalesOrder
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Update LastModifiedDate whenever a SalesOrder is updated
    UPDATE SalesOrder
    SET LastModifiedDate = GETDATE()
    FROM SalesOrder SO
    JOIN inserted i ON SO.SalesOrderId = i.SalesOrderId;
END;