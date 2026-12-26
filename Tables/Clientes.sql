CREATE TABLE dbo.Clientes (
    IdCliente      INT IDENTITY(1,1) NOT NULL,
    Nombre         VARCHAR(80)       NOT NULL,
    TotalComprado  DECIMAL(10,2)     NOT NULL CONSTRAINT DF_Clientes_Total DEFAULT 0,
    Telefono       VARCHAR(15)       NULL,
    CONSTRAINT PK_Clientes PRIMARY KEY (IdCliente)
);