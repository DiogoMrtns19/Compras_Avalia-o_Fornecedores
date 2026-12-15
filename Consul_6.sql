SELECT
    PR.nome AS Produto,
    SUM(L.quantidade) AS QuantidadeTotal
FROM Produto PR
INNER JOIN LinhaPedido L
    ON PR.idProduto = L.idProduto
GROUP BY PR.idProduto, PR.nome
ORDER BY QuantidadeTotal DESC;
GO