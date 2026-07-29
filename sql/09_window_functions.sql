USE CarneCertaAnalytics;
GO


-- ==========================================
-- Ranking de lojas por faturamento
-- ==========================================

SELECT
    l.nome_loja,
    SUM(v.valor_total) AS faturamento,

    RANK() OVER(
        ORDER BY SUM(v.valor_total) DESC
    ) AS ranking

FROM fato_vendas v

INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja

GROUP BY l.nome_loja;



-- ==========================================
-- Ranking dos produtos mais vendidos
-- ==========================================

SELECT
    p.nome_produto,

    SUM(i.quantidade) AS quantidade_vendida,

    ROW_NUMBER() OVER(
        ORDER BY SUM(i.quantidade) DESC
    ) AS ranking_produto

FROM fato_itens_venda i

INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto

GROUP BY p.nome_produto;



-- ==========================================
-- Participação acumulada do faturamento
-- ==========================================

SELECT
    v.id_venda,
    v.valor_total,

    SUM(v.valor_total) OVER(
        ORDER BY v.id_venda
    ) AS faturamento_acumulado

FROM fato_vendas v;



-- ==========================================
-- Comparação da venda com média geral
-- ==========================================

SELECT
    id_venda,
    valor_total,

    AVG(valor_total) OVER() AS media_vendas

FROM fato_vendas;

GO