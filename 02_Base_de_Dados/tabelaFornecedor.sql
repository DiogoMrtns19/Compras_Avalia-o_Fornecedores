USE ComprasFornecedores;
GO

CREATE TABLE Fornecedor (
    idFornecedor INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nif VARCHAR(9) NOT NULL UNIQUE,
    morada VARCHAR(150),
    telefone VARCHAR(20),
    email VARCHAR(100)
);
GO