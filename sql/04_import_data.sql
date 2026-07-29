USE CarneCertaAnalytics;
GO

-- ==========================================
-- Importar Clientes
-- ==========================================

BULK INSERT dim_cliente
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\clientes.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO

-- ==========================================
-- Importar Produtos
-- ==========================================

BULK INSERT dim_produto
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\produtos.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO

-- ==========================================
-- Importar Lojas
-- ==========================================

BULK INSERT dim_loja
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\lojas.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO

-- ==========================================
-- Importar Funcionários
-- ==========================================

BULK INSERT dim_funcionario
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\funcionarios.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO

-- ==========================================
-- Importar Vendas
-- ==========================================

BULK INSERT fato_vendas
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\vendas.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO

-- ==========================================
-- Importar Itens de Venda
-- ==========================================

BULK INSERT fato_itens_venda
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\itens_venda.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO

-- ==========================================
-- Importar Estoque
-- ==========================================

BULK INSERT fato_estoque
FROM 'C:\Users\HOME\OneDrive\Desktop\Cases\case-01-inteligencia-comercial-acougues\data\raw\estoque.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);
GO