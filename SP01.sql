USE ComprasFornecedores;
GO

-- Teste da Stored Procedure
EXEC sp_CriarPedido
    @idFornecedor = 1,
    @dataPedido = '2026-12-13',
    @dataPrevistaEntrega = '2026-12-20';

    
-- Verificar se o pedido foi criado
    SELECT TOP (1)
    idPedido,
    dataPedido,
    dataPrevistaEntrega,
    estado,
    valorTotal,
    idFornecedor
FROM Pedido
ORDER BY idPedido DESC;