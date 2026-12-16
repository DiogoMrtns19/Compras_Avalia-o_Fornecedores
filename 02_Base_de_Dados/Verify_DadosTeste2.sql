SELECT COUNT(*) AS TotalPedidos
FROM Pedido;

SELECT COUNT(*) AS TotalLinhas
FROM LinhaPedido;

SELECT
    idPedido,
    dataPedido,
    estado,
    valorTotal
FROM Pedido
ORDER BY idPedido;