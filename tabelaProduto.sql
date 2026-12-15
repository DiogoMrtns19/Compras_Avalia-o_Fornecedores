USE ComprasFornecedores;
GO

CREATE TABLE Produto (
    idProduto INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precoReferencia DECIMAL(10,2) NOT NULL,

    CONSTRAINT CK_Produto_Preco
        CHECK (precoReferencia >= 0)
);
GO