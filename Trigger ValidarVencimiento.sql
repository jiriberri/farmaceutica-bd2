USE Farmaceutica
GO

CREATE OR ALTER TRIGGER TG_VentaDetalle_ValidarVencimiento
ON VentaDetalle
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted I
        INNER JOIN Lote L ON L.IDLote = I.IDLote
        WHERE L.FechaVencimiento < CAST(GETDATE() AS DATE)
    )
    BEGIN
        RAISERROR('No se puede vender un producto vencido.', 16, 1);
        ROLLBACK TRANSACTION;
		RETURN
    END;

	INSERT INTO VentaDetalle(IDVenta, ItemNro, IDLote, IDProducto, Cantidad, PrecioUnit, DescOS, Subtotal)
        SELECT IDVenta, ItemNro, IDLote, IDProducto, Cantidad, PrecioUnit, DescOS, Subtotal
        FROM inserted;
END