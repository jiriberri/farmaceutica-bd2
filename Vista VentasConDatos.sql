USE Farmaceutica
GO

CREATE VIEW Vista_VentasConDatos AS
SELECT 
    V.IDVenta,
    V.FechaHora,
    C.DNI AS ClienteDNI,
    C.Apellido AS ClienteApellido,
    C.Nombre AS ClienteNombre,
    C.IDObraSocial,
    U.Username AS Usuario,
    MP.Descripcion AS MetodoPago,
    V.TotalBruto,
    V.TotalDescOS,
    V.TotalNeto

FROM Venta V
LEFT JOIN Cliente C ON V.IDCliente = C.IDCliente
INNER JOIN Usuario U ON V.IDUsuario = U.IDUsuario
INNER JOIN MetodoPago MP ON V.IDMetodoPago = MP.IDMetodoPago;