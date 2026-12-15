USE ComprasFornecedores;
GO

INSERT INTO LinhaPedido
(idPedido, idProduto, quantidade, precoUnitario)
VALUES
(32, 1, 5, 450.00);
GO

UPDATE Pedido
SET valorTotal = (
    SELECT SUM(quantidade * precoUnitario)
    FROM LinhaPedido
    WHERE idPedido = 32
)
WHERE idPedido = 32;
GO

SELECT
    idPedido,
    estado,
    valorTotal,
    idFornecedor
FROM Pedido
WHERE idPedido = 32;