SELECT
    F.nome AS Fornecedor,
    AVG(A.pontuacaoFinal) AS ClassificacaoMedia
FROM Fornecedor F
INNER JOIN Avaliacao A
    ON F.idFornecedor = A.idFornecedor
GROUP BY F.idFornecedor, F.nome
ORDER BY ClassificacaoMedia DESC;
GO