USE CarneCertaAnalytics;
GO

-- ==========================================
-- Receita Total
-- ==========================================

SELECT
    SUM(valor_total) AS receita_total
FROM fato_vendas;


-- ==========================================
-- Ticket Médio
-- ==========================================

SELECT
    AVG(valor_total) AS ticket_medio
FROM fato_vendas;


-- ==========================================
-- Receita por Loja
-- ==========================================

SELECT
    l.nome_loja,
    SUM(v.valor_total) AS receita
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja
ORDER BY receita DESC;


-- ==========================================
-- Quantidade de Vendas por Loja
-- ==========================================

SELECT
    l.nome_loja,
    COUNT(v.id_venda) AS quantidade_vendas
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja
ORDER BY quantidade_vendas DESC;
GO


-- ==========================================
-- Top 10 Produtos por Quantidade Vendida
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
-- Top 10 Produtos por Receita
-- ==========================================

SELECT TOP 10
    p.nome_produto,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS receita
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY receita DESC;


-- ==========================================
-- Receita por Categoria
-- ==========================================

SELECT
    p.categoria,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS receita
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY p.categoria
ORDER BY receita DESC;

-- ==========================================
-- Top 10 Clientes por Faturamento
-- ==========================================

SELECT TOP 10
    c.nome_cliente,
    SUM(v.valor_total) AS total_gasto,
    COUNT(v.id_venda) AS quantidade_compras
FROM fato_vendas v
INNER JOIN dim_cliente c
    ON v.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY total_gasto DESC;


-- ==========================================
-- Clientes por Cidade
-- ==========================================

SELECT
    cidade,
    COUNT(*) AS total_clientes
FROM dim_cliente
GROUP BY cidade
ORDER BY total_clientes DESC;


-- ==========================================
-- Ticket Médio por Cliente
-- ==========================================

SELECT TOP 10
    c.nome_cliente,
    AVG(v.valor_total) AS ticket_medio,
    COUNT(v.id_venda) AS compras
FROM fato_vendas v
INNER JOIN dim_cliente c
    ON v.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
HAVING COUNT(v.id_venda) >= 3
ORDER BY ticket_medio DESC;


-- ==========================================
-- Clientes com Maior Frequência de Compras
-- ==========================================

SELECT TOP 10
    c.nome_cliente,
    COUNT(v.id_venda) AS quantidade_compras
FROM fato_vendas v
INNER JOIN dim_cliente c
    ON v.id_cliente = c.id_cliente
GROUP BY c.nome_cliente
ORDER BY quantidade_compras DESC;


-- ==========================================
-- Produtos com Menor Estoque
-- ==========================================

SELECT TOP 10
    p.nome_produto,
    SUM(e.quantidade_disponivel) AS estoque_total
FROM fato_estoque e
INNER JOIN dim_produto p
    ON e.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY estoque_total ASC;


-- ==========================================
-- Produtos com Maiores Perdas
-- ==========================================

SELECT TOP 10
    p.nome_produto,
    SUM(e.perdas) AS perdas
FROM fato_estoque e
INNER JOIN dim_produto p
    ON e.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY perdas DESC;


-- ==========================================
-- Estoque por Categoria
-- ==========================================

SELECT
    p.categoria,
    SUM(e.quantidade_disponivel) AS estoque
FROM fato_estoque e
INNER JOIN dim_produto p
    ON e.id_produto = p.id_produto
GROUP BY p.categoria
ORDER BY estoque DESC;


-- ==========================================
-- Taxa de Perdas por Produto
-- ==========================================

SELECT
    p.nome_produto,
    SUM(e.quantidade_disponivel) AS estoque,
    SUM(e.perdas) AS perdas,
    ROUND(
        (SUM(e.perdas) * 100.0) /
        NULLIF(SUM(e.quantidade_disponivel) + SUM(e.perdas), 0),
        2
    ) AS percentual_perda
FROM fato_estoque e
INNER JOIN dim_produto p
    ON e.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY percentual_perda DESC;

-- ==========================================
-- KPI 1 - Receita Total
-- ==========================================

SELECT
    SUM(valor_total) AS receita_total
FROM fato_vendas;


-- ==========================================
-- KPI 2 - Ticket Médio
-- ==========================================

SELECT
    AVG(valor_total) AS ticket_medio
FROM fato_vendas;


-- ==========================================
-- KPI 3 - Número de Vendas
-- ==========================================

SELECT
    COUNT(*) AS total_vendas
FROM fato_vendas;


-- ==========================================
-- KPI 4 - Clientes Ativos
-- ==========================================

SELECT
    COUNT(DISTINCT id_cliente) AS clientes_ativos
FROM fato_vendas;


-- ==========================================
-- KPI 5 - Loja Líder em Receita
-- ==========================================

SELECT TOP 1
    l.nome_loja,
    SUM(v.valor_total) AS receita
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja
ORDER BY receita DESC;


-- ==========================================
-- KPI 6 - Produto Campeão de Receita
-- ==========================================

SELECT TOP 1
    p.nome_produto,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS receita
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY receita DESC;


-- ==========================================
-- KPI 7 - Categoria Campeã
-- ==========================================

SELECT TOP 1
    p.categoria,
    SUM(i.quantidade * i.preco_unitario - i.desconto) AS receita
FROM fato_itens_venda i
INNER JOIN dim_produto p
    ON i.id_produto = p.id_produto
GROUP BY p.categoria
ORDER BY receita DESC;


-- ==========================================
-- KPI 8 - Produto com Maior Perda
-- ==========================================

SELECT TOP 1
    p.nome_produto,
    SUM(e.perdas) AS perdas
FROM fato_estoque e
INNER JOIN dim_produto p
    ON e.id_produto = p.id_produto
GROUP BY p.nome_produto
ORDER BY perdas DESC;