USE ComprasFornecedores;
GO

EXEC sp_AvaliarFornecedor
    @idPedido = 32,
    @qualidadeEntrega = 90,
    @comentarios = 'Produtos em boas condicoes';
GO

SELECT
    A.idAvaliacao,
    F.nome AS Fornecedor,
    A.idPedido,
    A.qualidadeEntrega,
    A.prazoEntrega,
    A.pontuacaoFinal,
    A.comentarios
FROM Avaliacao A
INNER JOIN Fornecedor F
    ON A.idFornecedor = F.idFornecedor
WHERE A.idPedido = 32;