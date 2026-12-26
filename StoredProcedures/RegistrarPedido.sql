CREATE PROCEDURE dbo.RegistrarPedido
    @IdCliente INT,
    @Total     DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    -- IF @Total <= 0
    --     THROW 50001, 'El total debe ser mayor que cero', 1;

    INSERT INTO dbo.Pedidos (IdCliente, Total) VALUES (@IdCliente, @Total);

    UPDATE dbo.Clientes
    SET TotalComprado = TotalComprado + @Total
    WHERE IdCliente = @IdCliente;
END;