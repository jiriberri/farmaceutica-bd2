USE Farmaceutica
GO

CREATE VIEW Vista_InformacionCliente AS
SELECT 
    C.DNI,
    C.Apellido,
    C.Nombre,
    DATEDIFF(YEAR, C.FechaNac, GETDATE()) AS Edad,
    C.Tel,
    C.NombrePlan,
    C.NroAfiliado,
    C.CoberturaPorc,
    OS.Nombre AS ObraSocial,
    OS.CoberturaPorDefecto,
    OS.Estado
FROM Cliente C
INNER JOIN ObraSocial OS ON OS.IDObraSocial = C.IDObraSocial