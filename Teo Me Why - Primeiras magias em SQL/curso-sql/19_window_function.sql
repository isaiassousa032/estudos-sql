WITH tb_cliente_dia AS (

SELECT * 
FROM transacoes
WHERE dtCriacao >= '2025-08-25'
AND dtCriacao < '2025-08-30'
GROUP BY IdCliente, dtDia

)

SELECT *, SUM(qtdeTransacao) OVER (PARTITION BY IdCliente ORDER BY dtDia) AS acum