USE CarneCertaAnalytics;
GO

-- ==========================================
-- Dimensão Cliente
-- ==========================================

CREATE TABLE dim_cliente (
    id_cliente INT PRIMARY KEY,
    nome_cliente VARCHAR(150) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    data_cadastro DATE NOT NULL
);
GO

-- ==========================================
-- Dimensão Produto
-- ==========================================

CREATE TABLE dim_produto (
    id_produto INT PRIMARY KEY,
    nome_produto VARCHAR(150) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    custo DECIMAL(10,2) NOT NULL,
    preco_venda DECIMAL(10,2) NOT NULL
);
GO

-- ==========================================
-- Dimensão Loja
-- ==========================================

CREATE TABLE dim_loja (
    id_loja INT PRIMARY KEY,
    nome_loja VARCHAR(150) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    regiao VARCHAR(100) NOT NULL
);
GO

-- ==========================================
-- Dimensão Funcionário
-- ==========================================

CREATE TABLE dim_funcionario (
    id_funcionario INT PRIMARY KEY,
    nome_funcionario VARCHAR(150) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    id_loja INT NOT NULL
);
GO

-- ==========================================
-- Fato Vendas
-- ==========================================

CREATE TABLE fato_vendas (
    id_venda INT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_loja INT NOT NULL,
    id_funcionario INT NOT NULL,
    id_data INT NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL
);
GO

-- ==========================================
-- Fato Itens Venda
-- ==========================================

CREATE TABLE fato_itens_venda (
    id_item INT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade DECIMAL(10,3) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    desconto DECIMAL(10,2) NOT NULL
);
GO
-- ==========================================
-- Fato Estoque
-- ==========================================

CREATE TABLE fato_estoque (
    id_estoque INT PRIMARY KEY,
    id_produto INT NOT NULL,
    id_loja INT NOT NULL,
    quantidade_disponivel DECIMAL(10,3) NOT NULL,
    perdas DECIMAL(10,3) NOT NULL
);
GO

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
