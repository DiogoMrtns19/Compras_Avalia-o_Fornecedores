USE ComprasFornecedores;
GO

-- Inserir 20 rececoes de encomendas

INSERT INTO Rececao
(idPedido, dataRececao, quantidadeRecebida, observacoes)
VALUES
(1, '2026-01-14', 7, 'Entrega dentro do prazo'),
(2, '2026-01-22', 110, 'Entrega com 2 dias de atraso'),
(3, '2026-01-25', 51, 'Entrega dentro do prazo'),
(4, '2026-02-18', 12, 'Entrega com 3 dias de atraso'),
(5, '2026-02-20', 9, 'Entrega dentro do prazo'),
(6, '2026-02-28', 9, 'Entrega com 3 dias de atraso'),
(7, '2026-03-15', 6, 'Entrega dentro do prazo'),
(8, '2026-03-22', 23, 'Entrega com 2 dias de atraso'),
(9, '2026-03-25', 12, 'Entrega dentro do prazo'),
(10, '2026-04-02', 17, 'Entrega com 3 dias de atraso'),
(11, '2026-04-15', 51, 'Entrega dentro do prazo'),
(12, '2026-04-23', 14, 'Entrega com 3 dias de atraso'),
(13, '2026-04-25', 6, 'Entrega dentro do prazo'),
(14, '2026-05-03', 31, 'Entrega com 3 dias de atraso'),
(15, '2026-05-15', 8, 'Entrega dentro do prazo'),
(16, '2026-05-22', 8, 'Entrega com 2 dias de atraso'),
(17, '2026-05-25', 6, 'Entrega dentro do prazo'),
(18, '2026-06-02', 16, 'Entrega com 3 dias de atraso'),
(19, '2026-06-15', 18, 'Entrega dentro do prazo'),
(20, '2026-06-23', 4, 'Entrega com 3 dias de atraso');
GO