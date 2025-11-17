USE Farmaceutica
GO

CREATE OR ALTER PROCEDURE dbo.sp_BuscarProductos
	@NombreProducto VARCHAR (100)
AS
BEGIN
SELECT 
        IDProducto,
        Codigo,
        Descripcion,
        Categoria,
        PrecioVigente,
	RequiereReceta = CASE WHEN RequiereReceta = 1 THEN 'Sí' ELSE 'No' END,
        Activo = CASE WHEN Activo = 1 THEN 'Sí' ELSE 'No' END
FROM Producto
WHERE Descripcion LIKE '%' + @NombreProducto + '%'
ORDER BY Descripcion
END