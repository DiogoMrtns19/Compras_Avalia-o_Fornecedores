USE ComprasFornecedores;
GO

CREATE OR ALTER PROCEDURE sp_CriarPedido
    @idFornecedor INT,
    @dataPedido DATE,
    @dataPrevistaEntrega DATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Verificar se o fornecedor existe
    IF NOT EXISTS (
        SELECT 1
        FROM Fornecedor
        WHERE idFornecedor = @idFornecedor
    )
    BEGIN
        THROW 50001, 'O fornecedor indicado nao existe.', 1;
    END;

    -- Validar as datas
    IF @dataPrevistaEntrega < @dataPedido
    BEGIN
        THROW 50002, 'A data prevista nao pode ser anterior a data do pedido.', 1;
    END;

    -- Criar o pedido
    INSERT INTO Pedido
    (
        dataPedido,
        dataPrevistaEntrega,
        estado,
        valorTotal,
        idFornecedor
    )
    VALUES
    (
        @dataPedido,
        @dataPrevistaEntrega,
        'Pendente',
        0,
        @idFornecedor
    );

    -- Apresentar o identificador do pedido criado
    SELECT SCOPE_IDENTITY() AS NovoPedido;
END;
GO

CREATE OR ALTER PROCEDURE sp_RegistarRececao
    @idPedido INT,
    @dataRececao DATE,
    @quantidadeRecebida INT,
    @observacoes VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Verificar se o pedido existe e bloquear alterações concorrentes
        IF NOT EXISTS (
            SELECT 1
            FROM Pedido WITH (UPDLOCK, HOLDLOCK)
            WHERE idPedido = @idPedido
              AND estado NOT IN ('Cancelado', 'Concluido')
        )
        BEGIN
            THROW 50003, 'Pedido inexistente ou indisponivel para rececao.', 1;
        END;

        -- Validar quantidade
        IF @quantidadeRecebida IS NULL OR @quantidadeRecebida <= 0
        BEGIN
            THROW 50004, 'A quantidade recebida deve ser superior a zero.', 1;
        END;

        -- Verificar a data da rececao
        IF @dataRececao IS NULL OR @dataRececao < (
            SELECT dataPedido
            FROM Pedido
            WHERE idPedido = @idPedido
        )
        BEGIN
            THROW 50005, 'A data de rececao e invalida.', 1;
        END;

        DECLARE @quantidadePedida INT;
        DECLARE @quantidadeAnterior INT;

        SELECT @quantidadePedida = SUM(quantidade)
        FROM LinhaPedido
        WHERE idPedido = @idPedido;

        SELECT @quantidadeAnterior =
            COALESCE(SUM(quantidadeRecebida), 0)
        FROM Rececao
        WHERE idPedido = @idPedido;

        IF @quantidadePedida IS NULL
        BEGIN
            THROW 50006, 'O pedido nao possui produtos.', 1;
        END;

        IF @quantidadeAnterior + @quantidadeRecebida > @quantidadePedida
        BEGIN
            THROW 50007, 'A quantidade recebida excede a quantidade encomendada.', 1;
        END;

        -- Registar a rececao
        INSERT INTO Rececao
        (
            idPedido,
            dataRececao,
            quantidadeRecebida,
            observacoes
        )
        VALUES
        (
            @idPedido,
            @dataRececao,
            @quantidadeRecebida,
            @observacoes
        );

        -- Atualizar o estado do pedido
        UPDATE Pedido
        SET estado =
            CASE
                WHEN @quantidadeAnterior + @quantidadeRecebida
                     = @quantidadePedida
                THEN 'Concluido'
                ELSE 'Parcialmente Recebido'
            END
        WHERE idPedido = @idPedido;

        COMMIT TRANSACTION;

        SELECT 'Rececao registada com sucesso.' AS Resultado;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO

CREATE OR ALTER PROCEDURE sp_AvaliarFornecedor
    @idPedido INT,
    @qualidadeEntrega INT,
    @comentarios VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @idFornecedor INT;
        DECLARE @dataPrevista DATE;
        DECLARE @dataRececao DATE;
        DECLARE @prazoEntrega INT;
        DECLARE @diasAtraso INT;

        -- Verificar se o pedido esta concluido
        SELECT
            @idFornecedor = idFornecedor,
            @dataPrevista = dataPrevistaEntrega
        FROM Pedido
        WHERE idPedido = @idPedido
          AND estado = 'Concluido';

        IF @idFornecedor IS NULL
        BEGIN
            THROW 50008, 'O pedido nao existe ou nao esta concluido.', 1;
        END;

        -- Verificar se ja existe avaliacao
        IF EXISTS (
            SELECT 1
            FROM Avaliacao
            WHERE idPedido = @idPedido
        )
        BEGIN
            THROW 50009, 'Este pedido ja possui uma avaliacao.', 1;
        END;

        -- Validar qualidade
        IF @qualidadeEntrega IS NULL
           OR @qualidadeEntrega NOT BETWEEN 0 AND 100
        BEGIN
            THROW 50010, 'A qualidade deve estar entre 0 e 100.', 1;
        END;

        -- Obter a ultima data de rececao
        SELECT @dataRececao = MAX(dataRececao)
        FROM Rececao
        WHERE idPedido = @idPedido;

        IF @dataRececao IS NULL
        BEGIN
            THROW 50011, 'Nao existe rececao para este pedido.', 1;
        END;

        -- Calcular dias de atraso
        SET @diasAtraso =
            CASE
                WHEN @dataRececao <= @dataPrevista THEN 0
                ELSE DATEDIFF(DAY, @dataPrevista, @dataRececao)
            END;

        -- Calcular classificacao do prazo
        SET @prazoEntrega =
            CASE
                WHEN @diasAtraso = 0 THEN 100
                WHEN @diasAtraso BETWEEN 1 AND 3 THEN 80
                WHEN @diasAtraso BETWEEN 4 AND 7 THEN 60
                ELSE 30
            END;

        -- Registar avaliacao
        INSERT INTO Avaliacao
        (
            idFornecedor,
            idPedido,
            qualidadeEntrega,
            prazoEntrega,
            comentarios
        )
        VALUES
        (
            @idFornecedor,
            @idPedido,
            @qualidadeEntrega,
            @prazoEntrega,
            @comentarios
        );

        COMMIT TRANSACTION;

        -- Apresentar o resultado
        SELECT
            idAvaliacao,
            idFornecedor,
            idPedido,
            qualidadeEntrega,
            prazoEntrega,
            pontuacaoFinal
        FROM Avaliacao
        WHERE idPedido = @idPedido;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;
GO