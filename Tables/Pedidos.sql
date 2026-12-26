CREATE TABLE dbo.Pedidos (
    IdPedido   INT IDENTITY(1,1) NOT NULL,
    IdCliente  INT               NOT NULL,
    Total      DECIMAL(10,2)     NOT NULL,
    CONSTRAINT PK_Pedidos PRIMARY KEY (IdPedido),
    CONSTRAINT FK_Pedidos_Clientes FOREIGN KEY (IdCliente) REFERENCES dbo.Clientes (IdCliente)
);