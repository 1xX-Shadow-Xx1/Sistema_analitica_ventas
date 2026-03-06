CREATE DATABASE Sistema_Ventas_Analitica;
GO

USE Sistema_Ventas_Analitica;
GO

-- TABLAS DE DIMENSIONES (Puntas de la estrella)

-- Dimensión Tiempo
CREATE TABLE Dim_Tiempo (
    ID_Tiempo INT PRIMARY KEY, -- Formato YYYYMMDD 
    Fecha DATE NOT NULL,
    Anio INT NOT NULL,
    Trimestre INT NOT NULL,
    Mes INT NOT NULL,
    Nombre_Mes VARCHAR(20) NOT NULL,
    Dia INT NOT NULL
);

-- Dimensión Ubicación
CREATE TABLE Dim_Ubicacion (
    ID_Ubicacion INT PRIMARY KEY,
    Pais VARCHAR(100) NOT NULL,
    Region VARCHAR(100) NOT NULL,
    Ciudad VARCHAR(100) NOT NULL
);

-- Dimensión Producto 
CREATE TABLE Dim_Producto (
    ID_Producto INT PRIMARY KEY,
    Nombre_Producto VARCHAR(150) NOT NULL,
    Categoria VARCHAR(100) NOT NULL,
    Precio_Base DECIMAL(10,2) NOT NULL
);

-- Dimensión Cliente (Se actualiza por CSV y API)
CREATE TABLE Dim_Cliente (
    ID_Cliente INT PRIMARY KEY,
    Nombre_Cliente VARCHAR(150) NOT NULL,
    Tipo_Cliente VARCHAR(50) NOT NULL
);


-- TABLA DE HECHOS (Centro de la estrella)

-- Tabla de Ventas (Se carga por CSV y BD Externa Histórica)
CREATE TABLE Fact_Ventas (
    ID_Venta INT IDENTITY(1,1) PRIMARY KEY,
    ID_Transaccion INT NOT NULL, 
    ID_Tiempo INT NOT NULL,
    ID_Producto INT NOT NULL,
    ID_Cliente INT NOT NULL,
    ID_Ubicacion INT NOT NULL,
    
    -- Métricas
    Cantidad INT NOT NULL,
    Precio_Unitario DECIMAL(10,2) NOT NULL,
    Total_Venta DECIMAL(10,2) NOT NULL, 
    
    -- Control de Fuente
    Origen_Datos VARCHAR(50) NOT NULL, 
    
    -- Llaves Foráneas
    FOREIGN KEY (ID_Tiempo) REFERENCES Dim_Tiempo(ID_Tiempo),
    FOREIGN KEY (ID_Producto) REFERENCES Dim_Producto(ID_Producto),
    FOREIGN KEY (ID_Cliente) REFERENCES Dim_Cliente(ID_Cliente),
    FOREIGN KEY (ID_Ubicacion) REFERENCES Dim_Ubicacion(ID_Ubicacion)
);