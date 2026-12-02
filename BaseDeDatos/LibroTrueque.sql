-- =============================================================
-- LibroTrueque - script de la base de datos
-- Crea la base, las 4 tablas y unos datos de prueba.
-- Se corre completo en SQL Server Management Studio (F5).
-- Usuarios de prueba: ana@correo.com, luis@correo.com y
-- carmen@correo.com. La contraseña de los tres es Clave123
-- =============================================================

-- me paso a master, porque no se puede borrar la base si estoy parado en ella
USE master;
GO

-- Si la base ya existe la borro para empezar limpio
IF DB_ID('LibroTrueque') IS NOT NULL
BEGIN
    ALTER DATABASE LibroTrueque SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LibroTrueque;
END
GO

CREATE DATABASE LibroTrueque;
GO

USE LibroTrueque;
GO

-- Los padres que usan la página
CREATE TABLE Usuarios (
    Id          INT IDENTITY(1,1) PRIMARY KEY,
    Nombre      NVARCHAR(100) NOT NULL,
    Correo      NVARCHAR(100) NOT NULL UNIQUE,   -- no se pueden repetir correos
    Telefono    NVARCHAR(20)  NOT NULL,
    Contrasena  CHAR(64)      NOT NULL           -- se guarda cifrada con SHA-256, nunca el texto
);

-- Los libros que cada padre tiene para intercambiar
CREATE TABLE Libros (
    Id            INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId     INT NOT NULL REFERENCES Usuarios(Id),
    Titulo        NVARCHAR(150) NOT NULL,
    Materia       NVARCHAR(60)  NOT NULL,
    Grado         NVARCHAR(30)  NOT NULL,
    Editorial     NVARCHAR(80)  NOT NULL,
    EstadoFisico  NVARCHAR(10)  NOT NULL CHECK (EstadoFisico IN ('Nuevo', 'Bueno', 'Usado')),
    Disponible    BIT NOT NULL DEFAULT 1         -- 1 = disponible, 0 = ya se intercambió
);

-- Los libros que cada padre está buscando
CREATE TABLE LibrosNecesitados (
    Id         INT IDENTITY(1,1) PRIMARY KEY,
    UsuarioId  INT NOT NULL REFERENCES Usuarios(Id),
    Titulo     NVARCHAR(150) NOT NULL,
    Materia    NVARCHAR(60)  NOT NULL,
    Grado      NVARCHAR(30)  NOT NULL
);

-- Las propuestas: "te doy LibroOfrecido por tu LibroSolicitado"
CREATE TABLE Intercambios (
    Id                 INT IDENTITY(1,1) PRIMARY KEY,
    LibroSolicitadoId  INT NOT NULL REFERENCES Libros(Id),   -- el libro que quiero (es del otro padre)
    LibroOfrecidoId    INT NOT NULL REFERENCES Libros(Id),   -- el libro mío que doy a cambio
    SolicitanteId      INT NOT NULL REFERENCES Usuarios(Id), -- el padre que hizo la propuesta
    Estado             NVARCHAR(10) NOT NULL DEFAULT 'Pendiente'
                       CHECK (Estado IN ('Pendiente', 'Aceptado', 'Rechazado')),
    Fecha              DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- ------------------- Datos de prueba -------------------

-- La contraseña se guarda igual que la guarda la página: SHA-256 en hexadecimal
INSERT INTO Usuarios (Nombre, Correo, Telefono, Contrasena) VALUES
('Ana Martínez',    'ana@correo.com',    '809-555-0101', CONVERT(CHAR(64), HASHBYTES('SHA2_256', 'Clave123'), 2)),
('Luis Rodríguez',  'luis@correo.com',   '829-555-0202', CONVERT(CHAR(64), HASHBYTES('SHA2_256', 'Clave123'), 2)),
('Carmen Peña',     'carmen@correo.com', '849-555-0303', CONVERT(CHAR(64), HASHBYTES('SHA2_256', 'Clave123'), 2));

-- Libros de Ana (Id 1-3), de Luis (Id 4-6) y de Carmen (Id 7-9)
INSERT INTO Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible) VALUES
(1, 'Matemática 3',                'Matemática',               '3ro de primaria', 'Santillana', 'Bueno', 1),
(1, 'Lengua Española 3',           'Lengua Española',          '3ro de primaria', 'SM',         'Usado', 1),
(1, 'Ciencias Sociales 4',         'Ciencias Sociales',        '4to de primaria', 'Santillana', 'Nuevo', 0),
(2, 'Matemática 4',                'Matemática',               '4to de primaria', 'Santillana', 'Bueno', 1),
(2, 'Ciencias de la Naturaleza 4', 'Ciencias de la Naturaleza','4to de primaria', 'SM',         'Bueno', 1),
(2, 'Lengua Española 4',           'Lengua Española',          '4to de primaria', 'SM',         'Usado', 0),
(3, 'Inglés 5',                    'Inglés',                   '5to de primaria', 'Norma',      'Nuevo', 1),
(3, 'Matemática 1',                'Matemática',               '1ro de secundaria','Santillana','Bueno', 1),
(3, 'Ciencias Sociales 5',         'Ciencias Sociales',        '5to de primaria', 'SM',         'Usado', 1);

INSERT INTO LibrosNecesitados (UsuarioId, Titulo, Materia, Grado) VALUES
(1, 'Matemática 4',        'Matemática',        '4to de primaria'),
(1, 'Inglés 5',            'Inglés',            '5to de primaria'),
(2, 'Matemática 1',        'Matemática',        '1ro de secundaria'),
(3, 'Lengua Española 3',   'Lengua Española',   '3ro de primaria');

-- Una propuesta pendiente, una aceptada y una rechazada
INSERT INTO Intercambios (LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado, Fecha) VALUES
(4, 1, 1, 'Pendiente', DATEADD(DAY, -1, GETDATE())),  -- Ana pide Matemática 4 de Luis y ofrece Matemática 3
(6, 3, 1, 'Aceptado',  DATEADD(DAY, -5, GETDATE())),  -- Ana y Luis ya cambiaron (por eso esos dos libros no están disponibles)
(2, 9, 3, 'Rechazado', DATEADD(DAY, -3, GETDATE()));  -- Carmen pidió Lengua Española 3 y Ana dijo que no
GO
