USE ComprasFornecedores;
GO

SELECT
    name AS NomeProcedure
FROM sys.procedures
WHERE name IN (
    'sp_CriarPedido',
    'sp_RegistarRececao',
    'sp_AvaliarFornecedor'
)
ORDER BY name;