USE CarneCertaAnalytics;
GO

-- ==========================================
-- Foreign Keys - dim_funcionario
-- ==========================================

ALTER TABLE dim_funcionario
ADD CONSTRAINT FK_funcionario_loja
FOREIGN KEY (id_loja)
REFERENCES dim_loja(id_loja);
GO

-- ==========================================
-- Foreign Keys - fato_vendas
-- ==========================================

ALTER TABLE fato_vendas
ADD CONSTRAINT FK_vendas_cliente
FOREIGN KEY (id_cliente)
REFERENCES dim_cliente(id_cliente);
GO

ALTER TABLE fato_vendas
ADD CONSTRAINT FK_vendas_loja
FOREIGN KEY (id_loja)
REFERENCES dim_loja(id_loja);
GO

ALTER TABLE fato_vendas
ADD CONSTRAINT FK_vendas_funcionario
FOREIGN KEY (id_funcionario)
REFERENCES dim_funcionario(id_funcionario);
GO

-- ==========================================
-- Foreign Keys - fato_itens_venda
-- ==========================================

ALTER TABLE fato_itens_venda
ADD CONSTRAINT FK_itens_venda
FOREIGN KEY (id_venda)
REFERENCES fato_vendas(id_venda);
GO

ALTER TABLE fato_itens_venda
ADD CONSTRAINT FK_itens_produto
FOREIGN KEY (id_produto)
REFERENCES dim_produto(id_produto);
GO

-- ==========================================
-- Foreign Keys - fato_estoque
-- ==========================================

ALTER TABLE fato_estoque
ADD CONSTRAINT FK_estoque_produto
FOREIGN KEY (id_produto)
REFERENCES dim_produto(id_produto);
GO

ALTER TABLE fato_estoque
ADD CONSTRAINT FK_estoque_loja
FOREIGN KEY (id_loja)
REFERENCES dim_loja(id_loja);
GO