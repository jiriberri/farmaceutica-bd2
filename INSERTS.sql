USE Farmaceutica;
GO

INSERT INTO dbo.ObraSocial (Nombre, Estado, CoberturaPorDefecto) VALUES
('Osde', 1, 0.80),
('Omint', 1, 0.60),
('Medife', 1, 0.70),
('Swiss Medical', 1, 0.75),
('Medicus', 1, 0.65),
('Prevencion Salud', 1, 0.55),
('Avalian', 1, 0.50),
('Galeno', 1, 0.70),
('Sancor Salud', 1, 0.60),
('Federada Salud', 1, 0.50);
GO

INSERT INTO dbo.Producto (Codigo, Descripcion, Categoria, PrecioVigente, RequiereReceta, Activo) VALUES
('P001', 'Ibuprofeno 400mg comprimidos x10', 'Analgesico', 6000, 0, 1),
('P002', 'Paracetamol 500mg comprimidos x10', 'Analgesico', 5500, 0, 1),
('P003', 'Amoxicilina 500mg capsulas x12', 'Antibiotico', 17500, 1, 1),
('P004', 'Amoxicilina Clavulanico 875/125mg x14', 'Antibiotico', 26000, 1, 1),
('P005', 'Losartan 50mg comprimidos x30', 'Antihipertensivo', 14000, 1, 1),
('P006', 'Omeprazol 20mg capsulas x14', 'Gastrointestinal', 7500, 0, 1),
('P007', 'Ranitidina 150mg comprimidos x20', 'Gastrointestinal', 8500, 0, 1),
('P008', 'Metformina 850mg comprimidos x30', 'Antidiabetico', 15500, 1, 1),
('P009', 'Ibuprofeno pediatrico 2 por ciento jarabe 100ml', 'Pediatria', 9500, 0, 1),
('P010', 'Paracetamol pediatrico 2 por ciento jarabe 100ml', 'Pediatria', 9000, 0, 1),
('P011', 'Aspirina 500mg x12', 'Analgesico', 6500, 0, 1),
('P012', 'Atorvastatina 20mg x30', 'Colesterol', 22500, 1, 1),
('P013', 'Salbutamol aerosol 100 dosis', 'Respiratorio', 19000, 1, 1),
('P014', 'Budesonida aerosol 200 dosis', 'Respiratorio', 31000, 1, 1),
('P015', 'Diclofenac sodico 50mg x20', 'Analgesico', 7000, 0, 1),
('P016', 'Ketorolac 10mg x20', 'Analgesico', 10500, 1, 1),
('P017', 'Enalapril 10mg x30', 'Antihipertensivo', 13000, 1, 1),
('P018', 'Insulina NPH 10ml', 'Antidiabetico', 47500, 1, 1),
('P019', 'Alcohol en gel 250ml', 'Higiene', 4500, 0, 1),
('P020', 'Tafirol 1g x10', 'Analgesico', 8500, 0, 1);
GO

INSERT INTO dbo.MetodoPago (Descripcion, Activo) VALUES
('Efectivo', 1),
('Credito', 1),
('Debito', 1),
('Mercadopago', 1),
('Modo', 1),
('CuentaDNI', 1),
('PersonalPay', 1),
('Transferencia', 1);
GO

INSERT INTO dbo.Usuario (Username, HashPass, Rol, Activo) VALUES
('admin', 0xA1, 'ADMIN', 1),
('vendedor1', 0xB2, 'VENDEDOR', 1),
('vendedor2', 0xC3, 'VENDEDOR', 1),
('supervisor', 0xD4, 'SUPERVISOR', 1);
GO

INSERT INTO dbo.Cliente (DNI, Apellido, Nombre, FechaNac, Email, Tel, IDObraSocial, NroAfiliado, NombrePlan, CoberturaPorc) VALUES
('30111222', 'Gomez', 'Juan', '1988-03-12', 'juan.gomez@mail.com', '1133557799', 1, 'OSDE1234', '210', NULL),
('28999888', 'Perez', 'Maria', '1990-07-05', 'maria.perez@mail.com', '1122334455', 2, 'OMI4321', 'B1', NULL),
('31222444', 'Lopez', 'Carlos', '1985-11-22', 'carlos.lopez@mail.com', '1144556677', 3, 'MED5522', 'Rojo', NULL),
('27777888', 'Martinez', 'Sofia', '1993-01-15', 'sofia.martinez@mail.com', '1199887766', 4, 'SWM7788', 'Plan A', NULL),
('33322111', 'Rodriguez', 'Lucia', '1995-09-17', 'lucia.rodriguez@mail.com', '1166442211', 5, 'MEDIC9988', 'ORO', NULL),
('29999111', 'Fernandez', 'Diego', '1982-04-30', 'diego.fernandez@mail.com', '1177994466', 6, 'PREV3322', 'Basico', NULL),
('32211333', 'Garcia', 'Florencia', '1999-12-01', 'florencia.garcia@mail.com', '1155667788', 7, 'AVA5566', 'Standard', NULL),
('34455666', 'Ruiz', 'Emanuel', '1987-06-08', 'emanuel.ruiz@mail.com', '1144221100', 8, 'GAL2211', 'Plus', NULL),
('36667777', 'Sosa', 'Camila', '1992-08-25', 'camila.sosa@mail.com', '1133112244', 9, 'SAN9988', '110', NULL),
('38889999', 'Diaz', 'Valentin', '1996-10-14', 'valentin.diaz@mail.com', '1122003344', 10, 'FED6655', 'Joven', NULL),

-- Clientes sin obra social (IDObraSocial NULL)
('40111222', 'Mendez', 'Laura', '1989-05-09', 'laura.mendez@mail.com', '1133225566', NULL, NULL, NULL, NULL),
('41222333', 'Aguirre', 'Matias', '1984-02-02', 'matias.aguirre@mail.com', '1144550099', NULL, NULL, NULL, NULL),
('42333444', 'Ponce', 'Eliana', '1997-04-22', 'eliana.ponce@mail.com', '1188991122', NULL, NULL, NULL, NULL),
('43444555', 'Silva', 'Gabriel', '1981-07-13', 'gabriel.silva@mail.com', '1199448822', NULL, NULL, NULL, NULL),
('44555666', 'Castro', 'Nadia', '1994-01-11', 'nadia.castro@mail.com', '1177556644', NULL, NULL, NULL, NULL),

-- Clientes con obra social pero cobertura personalizada
('45666777', 'Molina', 'Jorge', '1986-03-10', 'jorge.molina@mail.com', '1166557788', 1, 'OSDE9988', '310', 0.50),
('46777888', 'Roman', 'Daiana', '1991-11-19', 'daiana.roman@mail.com', '1155332299', 4, 'SWM3322', 'Plan B', 0.30),

-- Clientes extra
('47888999', 'Quiroga', 'Facundo', '1998-08-03', 'facundo.quiroga@mail.com', '1133456790', 3, 'MED7788', 'Azul', NULL),
('48999000', 'Acosta', 'Julieta', '1993-02-27', 'julieta.acosta@mail.com', '1122567890', NULL, NULL, NULL, NULL),
('49000111', 'Benitez', 'Tomas', '1990-12-12', 'tomas.benitez@mail.com', '1199765432', 9, 'SAN8822', '210', NULL);
GO

INSERT INTO dbo.Lote (IDProducto, NroLote, FechaVencimiento, StockActual) VALUES
(1,  'IBU-L001', '2026-03-10', 120),
(1,  'IBU-L002', '2027-01-15', 80),
(2,  'PAR-L001', '2026-06-20', 150),
(2,  'PAR-L002', '2027-02-10', 90),
(3,  'AMOX-L001',  '2026-12-01', 50),
(3,  'AMOX-L002', '2027-09-15', 70),
(4,  'AMOXCLAV-L001', '2026-05-30', 40),
(4,  'AMOXCLAV-L002', '2027-01-20', 55),
(5,  'LOS-L001', '2027-03-01', 60),
(5,  'LOS-L002', '2028-07-11', 40),
(6,  'OME-L001', '2026-08-18', 100),
(7,  'RANI-L001', '2027-02-14', 90),
(8,  'MET-L001', '2027-05-22', 110),
(9,  'IBU-PED-L001', '2026-11-09', 70),
(10, 'PAR-PED-L001', '2027-03-15', 75),
(11, 'ASP-L001', '2026-10-10', 140),
(12, 'ATV-L001', '2028-12-01', 60),
(13, 'SALB-L001', '2026-09-25', 45),
(13, 'SALB-L002', '2027-04-03', 55),
(14, 'BUD-L001', '2028-06-17', 35),
(15, 'DICLO-L001', '2026-12-22', 130),
(16, 'KETO-L001', '2027-03-11', 80),
(17, 'ENAL-L001', '2026-02-02', 90),
(18, 'INSNPH-L001', '2026-07-07', 30),
(19, 'ALGEL-L001', '2026-01-29', 200),
(20, 'TAFI-L001', '2027-11-11', 160);
GO

INSERT INTO dbo.Venta (FechaHora, IDCliente, IDUsuario, IDMetodoPago, TotalBruto, TotalDescOS, TotalNeto) VALUES
('2026-01-10T10:15:00', 1, 2, 1, 17500, 0, 17500),
('2026-01-11T15:30:00', 2, 3, 2, 25000, 0, 25000),
('2026-01-12T11:05:00', 3, 2, 3, 56500, 0, 56500),
('2026-01-13T18:20:00', 4, 2, 4, 50000, 0, 50000),
('2026-01-14T09:45:00', 5, 3, 1, 42000, 0, 42000),
('2026-01-15T13:10:00', 6, 3, 5, 28500, 0, 28500),
('2026-01-16T17:55:00', 11, 2, 1, 25000, 0, 25000),
('2026-01-17T12:40:00', 15, 4, 6, 17500, 0, 17500),
('2026-01-18T16:25:00', 18, 2, 7, 22500, 0, 22500),
('2026-01-19T19:05:00', 20, 3, 8, 24500, 0, 24500);
GO

INSERT INTO dbo.VentaDetalle (IDVenta, ItemNro, IDLote, IDProducto, Cantidad, PrecioUnit, DescOS, Subtotal) VALUES
(1, 1, 1, 1, 2, 6000, 0, 12000),
(1, 2, 3, 2, 1, 5500, 0,  5500),

(2, 1, 5, 3, 1, 17500, 0, 17500),
(2, 2, 11, 6, 1,  7500, 0,  7500),

(3, 1, 24, 18, 1, 47500, 0, 47500),
(3, 2, 25, 19, 2,  4500, 0,  9000),

(4, 1, 18, 13, 1, 19000, 0, 19000),
(4, 2, 20, 14, 1, 31000, 0, 31000),

(5, 1, 9, 5, 3, 14000, 0, 42000),

(6, 1, 13, 8, 1, 15500, 0, 15500),
(6, 2, 23, 17, 1, 13000, 0, 13000),

(7, 1, 14, 9,  1,  9500, 0,  9500),
(7, 2, 15, 10, 1,  9000, 0,  9000),
(7, 3, 16, 11, 1,  6500, 0,  6500),

(8, 1, 25, 19, 2,  4500, 0,  9000),
(8, 2, 26, 20, 1,  8500, 0,  8500),

(9, 1, 17, 12, 1, 22500, 0, 22500),

(10, 1, 21, 15, 2,  7000, 0, 14000),
(10, 2, 22, 16, 1, 10500, 0, 10500);
GO
