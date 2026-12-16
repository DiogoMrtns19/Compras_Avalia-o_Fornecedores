USE ComprasFornecedores;
GO

-- ============================================
-- TABELA PEDIDO
-- ============================================

CREATE TABLE Pedido (
    idPedido INT IDENTITY(1,1) PRIMARY KEY,
    dataPedido DATE NOT NULL,
    dataPrevistaEntrega DATE NOT NULL,
    estado VARCHAR(30) NOT NULL
        DEFAULT 'Pendente',
    valorTotal DECIMAL(10,2) NOT NULL
        DEFAULT 0,
    idFornecedor INT NOT NULL,

    CONSTRAINT FK_Pedido_Fornecedor
        FOREIGN KEY (idFornecedor)
        REFERENCES Fornecedor(idFornecedor),

    CONSTRAINT CK_Pedido_Valor
        CHECK (valorTotal >= 0),

    CONSTRAINT CK_Pedido_Datas
        CHECK (dataPrevistaEntrega >= dataPedido),

    CONSTRAINT CK_Pedido_Estado
        CHECK (estado IN (
            'Pendente',
            'Parcialmente Recebido',
            'Concluido',
            'Cancelado'
        ))
);
GO


-- ============================================
-- TABELA LINHAPEDIDO
-- ============================================

CREATE TABLE LinhaPedido (
    idLinha INT IDENTITY(1,1) PRIMARY KEY,
    idPedido INT NOT NULL,
    idProduto INT NOT NULL,
    quantidade INT NOT NULL,
    precoUnitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_LinhaPedido_Pedido
        FOREIGN KEY (idPedido)
        REFERENCES Pedido(idPedido),

    CONSTRAINT FK_LinhaPedido_Produto
        FOREIGN KEY (idProduto)
        REFERENCES Produto(idProduto),

    CONSTRAINT CK_LinhaPedido_Quantidade
        CHECK (quantidade > 0),

    CONSTRAINT CK_LinhaPedido_Preco
        CHECK (precoUnitario >= 0),

    CONSTRAINT UQ_LinhaPedido_Produto
        UNIQUE (idPedido, idProduto)
);
GO


-- ============================================
-- TABELA RECECAO
-- ============================================

CREATE TABLE Rececao (
    idRececao INT IDENTITY(1,1) PRIMARY KEY,
    idPedido INT NOT NULL,
    dataRececao DATE NOT NULL,
    quantidadeRecebida INT NOT NULL,
    observacoes VARCHAR(255),

    CONSTRAINT FK_Rececao_Pedido
        FOREIGN KEY (idPedido)
        REFERENCES Pedido(idPedido),

    CONSTRAINT CK_Rececao_Quantidade
        CHECK (quantidadeRecebida > 0)
);
GO


-- ============================================
-- TABELA AVALIACAO
-- ============================================

CREATE TABLE Avaliacao (
    idAvaliacao INT IDENTITY(1,1) PRIMARY KEY,
    idFornecedor INT NOT NULL,
    idPedido INT NOT NULL,
    qualidadeEntrega INT NOT NULL,
    prazoEntrega INT NOT NULL,

    pontuacaoFinal AS
        CAST(
            (qualidadeEntrega + prazoEntrega) / 2.0
            AS DECIMAL(5,2)
        ) PERSISTED,

    comentarios VARCHAR(255),

    CONSTRAINT FK_Avaliacao_Fornecedor
        FOREIGN KEY (idFornecedor)
        REFERENCES Fornecedor(idFornecedor),

    CONSTRAINT FK_Avaliacao_Pedido
        FOREIGN KEY (idPedido)
        REFERENCES Pedido(idPedido),

    CONSTRAINT UQ_Avaliacao_Pedido
        UNIQUE (idPedido),

    CONSTRAINT CK_Avaliacao_Qualidade
        CHECK (qualidadeEntrega BETWEEN 0 AND 100),

    CONSTRAINT CK_Avaliacao_Prazo
        CHECK (prazoEntrega BETWEEN 0 AND 100)
);
GO