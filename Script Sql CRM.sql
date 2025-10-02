-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS crm_escuela;
USE crm_escuela;

-- Tabla Clientes
CREATE TABLE Clientes (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(100) NOT NULL,
    CorreoElectronico VARCHAR(100),
    Telefono VARCHAR(20),
    Direccion VARCHAR(255),
    FechaCreacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    Activo TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

-- Tabla Contactos
CREATE TABLE Contactos (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    ClienteId INT NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL,
    Puesto VARCHAR(50),
    CorreoElectronico VARCHAR(100),
    Telefono VARCHAR(20),
    FOREIGN KEY (ClienteId) REFERENCES Clientes(Id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Tabla Ventas
CREATE TABLE Ventas (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    ClienteId INT NOT NULL,
    Titulo VARCHAR(200) NOT NULL,
    Descripcion TEXT,
    Monto DECIMAL(18,2),
    Estado VARCHAR(50) DEFAULT 'Abierta',
    FechaCreacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    FechaCierre DATETIME,
    FOREIGN KEY (ClienteId) REFERENCES Clientes(Id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Tabla Tareas
CREATE TABLE Tareas (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    VentaId INT,
    Titulo VARCHAR(200) NOT NULL,
    Descripcion TEXT,
    FechaVencimiento DATETIME,
    Prioridad VARCHAR(20) DEFAULT 'Media',
    Completada TINYINT(1) DEFAULT 0,
    FOREIGN KEY (VentaId) REFERENCES Ventas(Id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Tabla Usuarios
CREATE TABLE Usuarios (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    NombreUsuario VARCHAR(50) NOT NULL UNIQUE,
    HashContrasena VARCHAR(255) NOT NULL,
    CorreoElectronico VARCHAR(100) NOT NULL,
    Rol VARCHAR(20) DEFAULT 'Usuario'
) ENGINE=InnoDB;