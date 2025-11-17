USE Farmaceutica;
GO

-- 1) Creacion de tablas

CREATE TABLE dbo.ObraSocial (
    IDObraSocial INT IDENTITY(1,1) NOT NULL,
    Nombre VARCHAR(80) NOT NULL,
    Estado BIT NOT NULL CONSTRAINT DF_ObraSocial_Estado DEFAULT (1),
    CoberturaPorDefecto DECIMAL(5,4) NOT NULL CONSTRAINT DF_ObraSocial_Cobertura DEFAULT (0),

    CONSTRAINT PK_ObraSocial PRIMARY KEY (IDObraSocial),
    CONSTRAINT UQ_ObraSocial_Nombre UNIQUE (Nombre),
    CONSTRAINT CK_ObraSocial_Cobertura_Rango CHECK (CoberturaPorDefecto BETWEEN 0 AND 1)
);
GO

CREATE TABLE dbo.Producto (
    IDProducto INT IDENTITY(1,1) NOT NULL,
    Codigo VARCHAR(30) NOT NULL,
    Descripcion VARCHAR(120) NOT NULL,
    Categoria VARCHAR(60) NULL,
    PrecioVigente DECIMAL(12,2) NOT NULL,
    RequiereReceta BIT NOT NULL CONSTRAINT DF_Producto_RequiereReceta DEFAULT (0),
    Activo BIT NOT NULL CONSTRAINT DF_Producto_Activo DEFAULT (1),

    CONSTRAINT PK_Producto PRIMARY KEY (IDProducto),
    CONSTRAINT UQ_Producto_Codigo UNIQUE (Codigo),
    CONSTRAINT CK_Producto_Precio CHECK (PrecioVigente >= 0)
);
GO

CREATE TABLE dbo.Lote (
    IDLote INT IDENTITY(1,1) NOT NULL,
    IDProducto INT NOT NULL,
    NroLote VARCHAR(40) NOT NULL,
    FechaVencimiento DATE NOT NULL,
    StockActual INT NOT NULL CONSTRAINT DF_Lote_Stock DEFAULT (0),

    CONSTRAINT PK_Lote PRIMARY KEY (IDLote),
    CONSTRAINT UQ_Lote_Producto_Nro UNIQUE (IDProducto, NroLote),
    CONSTRAINT CK_Lote_Stock CHECK (StockActual >= 0)
)
GO

CREATE TABLE dbo.MetodoPago (
    IDMetodoPago INT IDENTITY (1,1) NOT NULL,
    Descripcion VARCHAR(40) NOT NULL,
    Activo BIT NOT NULL CONSTRAINT DF_MetodoPago_Activo DEFAULT (1),

    CONSTRAINT PK_MetodoPago PRIMARY KEY (IDMetodoPago),
    CONSTRAINT UQ_MetodoPago_Descripcion UNIQUE (Descripcion)
)
GO

CREATE TABLE dbo.Usuario (
    IDUsuario INT IDENTITY (1,1) NOT NULL,
    Username VARCHAR(40) NOT NULL,
    HashPass VARBINARY(256) NOT NULL,
    Rol Varchar(30) NOT NULL,
    Activo BIT NOT NULL CONSTRAINT DF_Usuario_Activo DEFAULT (1),

    CONSTRAINT PK_Usuario PRIMARY KEY (IDUsuario),
    CONSTRAINT UQ_Usuario_Username UNIQUE (Username)
)
GO

CREATE TABLE dbo.Cliente (
    IDCliente INT IDENTITY(1,1) NOT NULL,
    DNI VARCHAR(15) NOT NULL,
    Apellido VARCHAR(60) NOT NULL,
    Nombre  VARCHAR(60) NOT NULL,
    FechaNac DATE   NULL,
    Email VARCHAR(120) NULL,
    Tel VARCHAR(30) NULL,
    IDObraSocial INT NULL,
    NroAfiliado VARCHAR(30) NULL,
    NombrePlan VARCHAR(30) NULL,
    CoberturaPorc DECIMAL(5,4) NULL,
    
    CONSTRAINT PK_Cliente PRIMARY KEY (IDCliente),
    CONSTRAINT UQ_Cliente_DNI UNIQUE (DNI),
    CONSTRAINT CK_Cliente_Cobertura CHECK (CoberturaPorc BETWEEN 0 AND 1 OR CoberturaPorc IS NULL)
)
GO

CREATE TABLE dbo.Venta (
    IDVenta INT IDENTITY(1,1) NOT NULL,
    FechaHora DATETIME2(0) NOT NULL CONSTRAINT DF_Venta_Fecha DEFAULT (SYSDATETIME()),
    IDCliente INT NULL,
    IDUsuario INT NOT NULL,
    IDMetodoPago INT NOT NULL,
    TotalBruto DECIMAL(14,2) NOT NULL,
    TotalDescOS DECIMAL(14,2) NOT NULL CONSTRAINT DF_Venta_Desc DEFAULT (0),
    TotalNeto DECIMAL(14,2) NOT NULL,

    CONSTRAINT PK_Venta PRIMARY KEY (IDVenta),
    CONSTRAINT CK_Venta_Totales CHECK (TotalBruto >= 0 AND TotalDescOS >= 0 AND TotalNeto >= 0)
)
GO

CREATE TABLE dbo.VentaDetalle (
    IDVenta INT NOT NULL,
    ItemNro INT NOT NULL,
    IDLote INT NOT NULL,
    IDProducto INT NOT NULL,
    Cantidad INT NOT NULL,
    PrecioUnit DECIMAL(14,2)  NOT NULL,
    DescOS DECIMAL(14,2)  NOT NULL CONSTRAINT DF_VentaDet_Desc DEFAULT (0),
    Subtotal DECIMAL(14,2)  NOT NULL,

    CONSTRAINT PK_VentaDetalle PRIMARY KEY (IDVenta, ItemNro),
    CONSTRAINT CK_VentaDet_Cant CHECK (Cantidad > 0),
    CONSTRAINT CK_VentaDet_Precio CHECK (PrecioUnit >= 0 AND DescOS >= 0 AND Subtotal >= 0)
)
GO

-- 2) Seteo de FKs

USE Farmaceutica;
GO

ALTER TABLE Cliente
ADD CONSTRAINT FK_Cliente_ObraSocial
    FOREIGN KEY (IDObraSocial)
    REFERENCES ObraSocial(IDObraSocial)
    ON UPDATE NO ACTION
    ON DELETE SET NULL -- si se borra una OS entonces el cliente queda sin OS
GO

ALTER TABLE Lote
ADD CONSTRAINT FK_Lote_Producto
    FOREIGN KEY (IDProducto)
    REFERENCES Producto(IDProducto)
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
GO

ALTER TABLE Venta
ADD CONSTRAINT FK_Venta_Cliente
    FOREIGN KEY (IDCliente)
    REFERENCES Cliente(IDCliente)
    ON UPDATE NO ACTION
    ON DELETE SET NULL -- si se borra un cliente, la venta queda registrada igualmente
GO

ALTER TABLE Venta
ADD CONSTRAINT FK_Venta_Usuario
    FOREIGN KEY (IDUsuario)
    REFERENCES Usuario(IDUsuario)
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
GO


ALTER TABLE Venta
ADD CONSTRAINT FK_Venta_MetodoPago
    FOREIGN KEY (IDMetodoPago)
    REFERENCES MetodoPago(IDMetodoPago)
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
GO

ALTER TABLE VentaDetalle
ADD CONSTRAINT FK_VentaDet_Venta
    FOREIGN KEY (IDVenta)
    REFERENCES Venta(IDVenta)
    ON UPDATE NO ACTION
    ON DELETE CASCADE -- si se borra una venta, entonces tambien se borra su detalle
GO

ALTER TABLE VentaDetalle
ADD CONSTRAINT FK_VentaDet_Lote
    FOREIGN KEY (IDLote)
    REFERENCES Lote(IDLote)
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;
GO

ALTER TABLE VentaDetalle
ADD CONSTRAINT FK_VentaDet_Producto
    FOREIGN KEY (IDProducto)
    REFERENCES Producto(IDProducto)
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
GO