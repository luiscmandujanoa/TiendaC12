SET NOCOUNT ON;
GO
-- PRUEBA 1. Normal: un pedido de 100 deja el total del cliente en 100
BEGIN TRAN;
    DECLARE @Id INT, @Total DECIMAL(10,2);
    INSERT INTO dbo.Clientes (Nombre) VALUES ('Cliente Prueba');
    SET @Id = SCOPE_IDENTITY();

    EXEC dbo.RegistrarPedido @IdCliente = @Id, @Total = 100;

    SELECT @Total = TotalComprado FROM dbo.Clientes WHERE IdCliente = @Id;
ROLLBACK;

IF @Total = 100
    PRINT 'PRUEBA 1 OK';
ELSE
    THROW 50101, 'PRUEBA 1 FALLO: el total no es 100', 1;
GO
-- PRUEBA 2. Negativa: un total de -5 debe dar el error 50001
DECLARE @Error INT = 0;
BEGIN TRAN;
    BEGIN TRY
        INSERT INTO dbo.Clientes (Nombre) VALUES ('Cliente Prueba');
        DECLARE @Id INT = SCOPE_IDENTITY();
        EXEC dbo.RegistrarPedido @IdCliente = @Id, @Total = -5;
    END TRY
    BEGIN CATCH
        SET @Error = ERROR_NUMBER();
    END CATCH;
ROLLBACK;

IF @Error = 50001
    PRINT 'PRUEBA 2 OK';
ELSE
    THROW 50102, 'PRUEBA 2 FALLO: se acepto un total negativo', 1;
GO
-- PRUEBA 3. Integracion: dos pedidos seguidos dejan 2 filas y la suma correcta
BEGIN TRAN;
    DECLARE @Id INT, @Filas INT, @Total DECIMAL(10,2);
    INSERT INTO dbo.Clientes (Nombre) VALUES ('Cliente Prueba');
    SET @Id = SCOPE_IDENTITY();

    EXEC dbo.RegistrarPedido @IdCliente = @Id, @Total = 100;
    EXEC dbo.RegistrarPedido @IdCliente = @Id, @Total = 50;

    SELECT @Filas = COUNT(*) FROM dbo.Pedidos WHERE IdCliente = @Id;
    SELECT @Total = TotalComprado FROM dbo.Clientes WHERE IdCliente = @Id;
ROLLBACK;

IF @Filas = 2 AND @Total = 150
    PRINT 'PRUEBA 3 OK';
ELSE
    THROW 50103, 'PRUEBA 3 FALLO: pedidos y total no coinciden', 1;
GO
