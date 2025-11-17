USE Farmaceutica;
GO

CREATE TRIGGER TR_Lote_ActualizarProductoActivo
ON dbo.Lote
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE P
    SET Activo =
        CASE
            WHEN (
                SELECT ISNULL(SUM(L.StockActual), 0)
                FROM dbo.Lote L
                WHERE L.IDProducto = P.IDProducto
            ) <= 0
            OR
            NOT EXISTS (
                SELECT 1
                FROM dbo.Lote L
                WHERE L.IDProducto = P.IDProducto
                  AND L.StockActual > 0
                  AND L.FechaVencimiento > CAST(GETDATE() AS DATE)
            )
            THEN 0
            ELSE 1
        END
    FROM dbo.Producto P
    WHERE P.IDProducto IN (
        SELECT DISTINCT IDProducto
        FROM inserted
    );
END;
GO
