SELECT AVG(QtdePontos) AS mediaCarteira,
        MIN(QtdePontos) AS menorCarteira,
        MAX(QtdePontos) AS maiorCarteira,
        SUM(FlTwitch) AS totalTwitch
FROM clientes