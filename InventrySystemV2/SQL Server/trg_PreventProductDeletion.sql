CREATE TRIGGER trg_PreventProductDeletion
ON Product
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
 
    IF EXISTS (SELECT 1 FROM deleted d
               JOIN SalesOrderLine SOL ON d.ProductId = SOL.ProductId)
    BEGIN
        RAISERROR('Cannot delete product. It has associated sales order lines.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
 
    -- Proceed with deletion if no associated sales order lines exist
    DELETE FROM Product
    WHERE ProductId IN (SELECT ProductId FROM deleted);
END;