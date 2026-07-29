USE CarneCertaAnalytics;
GO


-- ==========================================
-- Faturamento por Loja e Ranking
-- ==========================================

SELECT
    l.nome_loja,
    SUM(v.valor_total) AS faturamento,
    RANK() OVER(
        ORDER BY SUM(v.valor_total) DESC
    ) AS ranking_loja
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja;



-- ==========================================
-- Participação das lojas no faturamento
-- ==========================================

SELECT
    l.nome_loja,
    SUM(v.valor_total) AS faturamento,
    (
        SUM(v.valor_total) * 100.0 /
        SUM(SUM(v.valor_total)) OVER()
    ) AS percentual_faturamento
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja;



-- ==========================================
-- Produtos com maior faturamento
-- ==========================================

SELECT TOP 10
    p.nome_produto,
    p.categoria,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS receita_gerada
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY 
    p.nome_produto,
    p.categoria
ORDER BY receita_gerada DESC;


GO