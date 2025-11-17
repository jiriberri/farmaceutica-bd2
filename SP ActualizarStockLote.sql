USE Farmaceutica;
GO

CREATE PROCEDURE dbo.sp_ActualizarStockLote
    @IDLote INT,
    @Cantidad INT,
    @TipoOperacion CHAR(1)  --'S' = sumar / 'R' = restar
AS
BEGIN
    IF @TipoOperacion = 'S'
    BEGIN
        UPDATE dbo.Lote
        SET StockActual = StockActual + @Cantidad
        WHERE IDLote = @IDLote;
    END
    ELSE IF @TipoOperacion = 'R'
    BEGIN
        UPDATE dbo.Lote
        SET StockActual = StockActual - @Cantidad
        WHERE IDLote = @IDLote;
    END
    ELSE
    BEGIN
        PRINT 'TipoOperacion invalido. Use S para sumar o R para restar.';
    END
END;
GO
