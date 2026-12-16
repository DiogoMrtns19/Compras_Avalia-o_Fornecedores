USE ComprasFornecedores;
GO

EXEC sp_RegistarRececao
    @idPedido = 32,
    @dataRececao = '2026-12-22',
    @quantidadeRecebida = 5,
    @observacoes = 'Entrega completa com 2 dias de atraso';
GO

SELECT
    P.idPedido,
    P.estado,
    P.valorTotal,
    R.dataRececao,
    R.quantidadeRecebida,
    R.observacoes
FROM Pedido P
INNER JOIN Rececao R
    ON P.idPedido = R.idPedido
WHERE P.idPedido = 32;

