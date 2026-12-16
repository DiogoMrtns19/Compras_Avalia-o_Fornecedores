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