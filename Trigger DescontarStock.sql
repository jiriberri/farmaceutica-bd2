USE Farmaceutica
GO

CREATE OR ALTER TRIGGER TG_VentaDetalle_DescontarStock
ON VentaDetalle
AFTER INSERT
AS
BEGIN

	UPDATE L SET L.StockActual = L.StockActual - I.Cantidad
    FROM dbo.Lote L
    INNER JOIN inserted I ON I.IDLote = L.IDLote;
END