USE CarneCertaAnalytics;
GO

-- ==========================================
-- Validação inicial das tabelas
-- ==========================================

SELECT COUNT(*) AS total_clientes
FROM dim_cliente;


SELECT COUNT(*) AS total_produtos
FROM dim_produto;


SELECT COUNT(*) AS total_vendas
FROM fato_vendas;


SELECT COUNT(*) AS total_itens_venda
FROM fato_itens_venda;


-- ==========================================
-- Faturamento total
-- ==========================================

SELECT 
    SUM(valor_total) AS faturamento_total
FROM fato_vendas;


-- ==========================================
-- Quantidade de vendas
-- ==========================================

SELECT 
    COUNT(id_venda) AS quantidade_vendas
FROM fato_vendas;


-- ==========================================
-- Ticket médio
-- ==========================================

SELECT 
    AVG(valor_total) AS ticket_medio
FROM fato_vendas;
GO

-- ==========================================
-- Faturamento por Loja
-- ==========================================

SELECT
    l.nome_loja,
    SUM(v.valor_total) AS faturamento
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja
ORDER BY faturamento DESC;


-- ==========================================
-- Quantidade de vendas por Loja
-- ==========================================

SELECT
    l.nome_loja,
    COUNT(v.id_venda) AS quantidade_vendas
FROM fato_vendas v
INNER JOIN dim_loja l
    ON v.id_loja = l.id_loja
GROUP BY l.nome_loja
ORDER BY quantidade_vendas DESC;


-- ==========================================
-- Produtos cadastrados por categoria
-- ==========================================

SELECT
    categoria,
    COUNT(id_produto) AS quantidade_produtos
FROM dim_produto
GROUP BY categoria
ORDER BY quantidade_produtos DESC;