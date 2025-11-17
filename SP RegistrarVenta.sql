USE Farmaceutica;
GO

CREATE PROCEDURE dbo.sp_RegistrarVentaCompleta
    @IDCliente INT,
    @IDUsuario INT,
    @IDMetodoPago INT,
    @IDLote INT,
    @IDProducto INT,
    @Cantidad INT
AS
BEGIN
    DECLARE
        @PrecioUnit DECIMAL(14,2),
        @Cobertura DECIMAL(5,4),
        @BrutoItem DECIMAL(14,2),
        @DescOSItem DECIMAL(14,2),
        @Subtotal DECIMAL(14,2),
        @TotalBruto DECIMAL(14,2),
        @TotalDescOS DECIMAL(14,2),
        @TotalNeto DECIMAL(14,2),
        @IDVenta INT;

    SELECT @PrecioUnit = p.PrecioVigente
    FROM dbo.Producto p
    WHERE p.IDProducto = @IDProducto;

    IF @IDCliente IS NULL
    BEGIN
        SET @Cobertura = 0;
    END
    ELSE
    BEGIN
        SELECT 
            @Cobertura = ISNULL(c.CoberturaPorc, o.CoberturaPorDefecto)
        FROM dbo.Cliente c
        LEFT JOIN dbo.ObraSocial o
            ON o.IDObraSocial = c.IDObraSocial
        WHERE c.IDCliente = @IDCliente;

        SET @Cobertura = ISNULL(@Cobertura, 0);
    END

    SET @BrutoItem = @Cantidad * @PrecioUnit;
    SET @DescOSItem = @BrutoItem * @Cobertura;
    SET @Subtotal = @BrutoItem - @DescOSItem;

    SET @TotalBruto = @BrutoItem;
    SET @TotalDescOS = @DescOSItem;
    SET @TotalNeto = @Subtotal;

    -- primer insert en tabla Venta

    INSERT INTO dbo.Venta
        (FechaHora, IDCliente, IDUsuario, IDMetodoPago, TotalBruto, TotalDescOS, TotalNeto)
    VALUES
        (DEFAULT, @IDCliente, @IDUsuario, @IDMetodoPago, @TotalBruto, @TotalDescOS, @TotalNeto);

    SET @IDVenta = @@IDENTITY;

    -- segundo insert en tabla VentaDetalle

    INSERT INTO dbo.VentaDetalle
        (IDVenta, ItemNro, IDLote, IDProducto, Cantidad, PrecioUnit, DescOS, Subtotal)
    VALUES
        (@IDVenta, 1, @IDLote, @IDProducto, @Cantidad, @PrecioUnit, @DescOSItem, @Subtotal);
END;
GO