USE Farmaceutica
GO   

CREATE VIEW vw_lotesProximosAVencer AS
SELECT
    L.IDLote,
    L.IDProducto,
    P.Codigo AS CodigoProducto,
    P.Descripcion,
    L.NroLote,
    L.FechaVencimiento,
    L.StockActual,
    DATEDIFF(DAY, CAST(GETDATE() AS DATE), L.FechaVencimiento) AS DiasHastaVencimiento
FROM dbo.Lote AS L
INNER JOIN dbo.Producto AS P
    ON P.IDProducto = L.IDProducto
WHERE
    L.StockActual > 0
    AND L.FechaVencimiento > CAST(GETDATE() AS DATE)
    AND L.FechaVencimiento <= DATEADD(DAY, 90, CAST(GETDATE() AS DATE));
GO