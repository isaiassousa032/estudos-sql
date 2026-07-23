-- Selecione todos os produtos que contém 'churn' no nome

SELECT *
FROM produtos
-- WHERE DescProduto IN ('Churn_10pp', 'Churn_2pp', 'Churn_5pp')
-- WHERE DescProduto LIKE '%churn%'; -- É mais custoso (consome mais recursos)
WHERE DescCategoriaProduto = 'churn_model' /* melhor forma de escrever a query, pois é mais performática
(consome menos recursos) */
