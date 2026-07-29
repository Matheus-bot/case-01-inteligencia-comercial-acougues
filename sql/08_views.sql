USE CarneCertaAnalytics;
GO


-- ==========================================
-- View: Faturamento por Loja
-- ==========================================

CREATE VIEW vw_faturamento_loja AS

SELECT
    l.nome_loja,
    COUNT(v.id_venda) AS quantidade_vendas,
    SUM(v.valor_total) AS faturamento
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja;

GO



-- ==========================================
-- View: Vendas Detalhadas
-- ==========================================

CREATE VIEW vw_vendas_detalhadas AS

SELECT
    v.id_venda,
    c.nome_cliente,
    l.nome_loja,
    f.nome_funcionario,
    v.valor_total
FROM fato_vendas v

INNER JOIN dim_cliente c
    ON v.id_cliente = c.id_cliente

INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja

INNER JOIN dim_funcionario f
    ON v.id_funcionario = f.id_funcionario;

GO



-- ==========================================
-- View: Desempenho dos Produtos
-- ==========================================

CREATE VIEW vw_desempenho_produtos AS

SELECT
    p.nome_produto,
    p.categoria,
    SUM(i.quantidade) AS quantidade_vendida,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS receita
FROM fato_itens_venda i

INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto

GROUP BY
    p.nome_produto,
    p.categoria;

GO