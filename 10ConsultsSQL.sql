USE ComprasFornecedores;
GO

SELECT
    idFornecedor,
    nome,
    nif,
    telefone,
    email
FROM Fornecedor
ORDER BY nome;
GO

SELECT
    P.idPedido,
    P.dataPedido,
    F.nome AS Fornecedor,
    P.estado,
    P.valorTotal
FROM Pedido P
INNER JOIN Fornecedor F
    ON P.idFornecedor = F.idFornecedor
ORDER BY P.dataPedido;
GO

SELECT
    F.nome AS Fornecedor,
    P.idPedido,
    P.dataPedido,
    P.valorTotal
FROM Fornecedor F
INNER JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
ORDER BY F.nome, P.dataPedido;
GO

SELECT
    F.nome AS Fornecedor,
    SUM(P.valorTotal) AS TotalCompras
FROM Fornecedor F
INNER JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
GROUP BY F.nome
ORDER BY TotalCompras DESC;
GO

SELECT
    F.nome AS Fornecedor,
    COUNT(P.idPedido) AS NumeroPedidos
FROM Fornecedor F
LEFT JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
GROUP BY F.idFornecedor, F.nome
ORDER BY NumeroPedidos DESC;
GO

SELECT
    PR.nome AS Produto,
    SUM(L.quantidade) AS QuantidadeTotal
FROM Produto PR
INNER JOIN LinhaPedido L
    ON PR.idProduto = L.idProduto
GROUP BY PR.idProduto, PR.nome
ORDER BY QuantidadeTotal DESC;
GO

SELECT
    YEAR(dataRececao) AS Ano,
    MONTH(dataRececao) AS Mes,
    COUNT(*) AS NumeroRececoes
FROM Rececao
GROUP BY
    YEAR(dataRececao),
    MONTH(dataRececao)
ORDER BY Ano, Mes;
GO

SELECT
    F.nome AS Fornecedor,
    AVG(A.pontuacaoFinal) AS ClassificacaoMedia
FROM Fornecedor F
INNER JOIN Avaliacao A
    ON F.idFornecedor = A.idFornecedor
GROUP BY F.idFornecedor, F.nome
ORDER BY ClassificacaoMedia DESC;
GO

SELECT TOP (5)
    F.nome AS Fornecedor,
    AVG(A.pontuacaoFinal) AS ClassificacaoMedia,
    COUNT(A.idAvaliacao) AS NumeroAvaliacoes
FROM Fornecedor F
INNER JOIN Avaliacao A
    ON F.idFornecedor = A.idFornecedor
GROUP BY F.idFornecedor, F.nome
ORDER BY ClassificacaoMedia DESC;
GO

SELECT
    F.nome AS Fornecedor,
    P.idPedido,
    P.dataPrevistaEntrega,
    R.dataRececao,
    DATEDIFF(
        DAY,
        P.dataPrevistaEntrega,
        R.dataRececao
    ) AS DiasAtraso
FROM Fornecedor F
INNER JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
INNER JOIN Rececao R
    ON P.idPedido = R.idPedido
WHERE R.dataRececao > P.dataPrevistaEntrega
ORDER BY DiasAtraso DESC;
GO