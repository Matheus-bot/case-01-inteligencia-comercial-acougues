USE CarneCertaAnalytics;
GO


-- ==========================================
-- Faturamento por Categoria
-- ==========================================

SELECT
    p.categoria,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS faturamento
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY p.categoria
ORDER BY faturamento DESC;



-- ==========================================
-- Produtos mais vendidos por quantidade
-- ==========================================

SELECT TOP 10
    p.nome_produto,
    SUM(i.quantidade) AS quantidade_vendida
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY quantidade_vendida DESC;



-- ==========================================
-- Clientes com maior consumo
-- ==========================================

SELECT TOP 10
    c.nome_cliente,
    SUM(v.valor_total) AS total_gasto
FROM fato_vendas v
INNER JOIN dim_cliente c
    ON v.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY total_gasto DESC;
GO