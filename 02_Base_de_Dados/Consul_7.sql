SELECT
    YEAR(dataRececao) AS Ano,
    MONTH(dataRececao) AS Mes,
    COUNT(*) AS NumeroRececoes
FROM Rececao
GROUP BY
    YEAR(dataRececao),
    MONTH(dataRececao)
ORDER BY Ano, Mes;
GO