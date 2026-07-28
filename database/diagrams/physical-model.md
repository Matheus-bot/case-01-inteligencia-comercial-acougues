# Modelo Físico de Dados

O modelo físico representa a estrutura final que será implementada no SQL Server.

Ele define tabelas, campos, tipos de dados, chaves primárias e relacionamentos.

---

# Tabelas Dimensão

## dim_cliente

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_cliente | INT | PRIMARY KEY |
| nome_cliente | VARCHAR(100) | NOT NULL |
| cidade | VARCHAR(50) | NULL |
| data_cadastro | DATE | NULL |

---

## dim_produto

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_produto | INT | PRIMARY KEY |
| nome_produto | VARCHAR(100) | NOT NULL |
| categoria | VARCHAR(50) | NOT NULL |
| custo | DECIMAL(10,2) | NOT NULL |
| preco_venda | DECIMAL(10,2) | NOT NULL |

---

## dim_loja

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_loja | INT | PRIMARY KEY |
| nome_loja | VARCHAR(100) | NOT NULL |
| cidade | VARCHAR(50) | NOT NULL |
| regiao | VARCHAR(50) | NULL |

---

## dim_funcionario

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_funcionario | INT | PRIMARY KEY |
| nome_funcionario | VARCHAR(100) | NOT NULL |
| cargo | VARCHAR(50) | NOT NULL |

---

## dim_data

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_data | INT | PRIMARY KEY |
| data_completa | DATE | NOT NULL |
| ano | INT | NOT NULL |
| mes | INT | NOT NULL |
| dia_semana | VARCHAR(20) | NOT NULL |

---

# Tabelas Fato

## fact_venda

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_venda | INT | PRIMARY KEY |
| id_cliente | INT | FOREIGN KEY |
| id_loja | INT | FOREIGN KEY |
| id_funcionario | INT | FOREIGN KEY |
| id_data | INT | FOREIGN KEY |
| valor_total | DECIMAL(10,2) | NOT NULL |

---

## fact_item_venda

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_item | INT | PRIMARY KEY |
| id_venda | INT | FOREIGN KEY |
| id_produto | INT | FOREIGN KEY |
| quantidade | DECIMAL(10,3) | NOT NULL |
| preco_unitario | DECIMAL(10,2) | NOT NULL |
| desconto | DECIMAL(10,2) | NULL |

---

## fact_estoque

| Campo | Tipo SQL Server | Restrição |
|---|---|---|
| id_estoque | INT | PRIMARY KEY |
| id_produto | INT | FOREIGN KEY |
| id_loja | INT | FOREIGN KEY |
| quantidade_disponivel | DECIMAL(10,3) | NOT NULL |
| perdas | DECIMAL(10,3) | NULL |

---

# Relacionamentos

```text
dim_cliente (1)
       |
       |
       N
fact_venda


dim_loja (1)
       |
       |
       N
fact_venda


dim_funcionario (1)
       |
       |
       N
fact_venda


dim_data (1)
       |
       |
       N
fact_venda


fact_venda (1)
       |
       |
       N
fact_item_venda


dim_produto (1)
       |
       |
       N
fact_item_venda


dim_produto (1)
       |
       |
       N
fact_estoque


dim_loja (1)
       |
       |
       N
fact_estoque
```

---

# Estratégia de Modelagem

O banco seguirá uma abordagem dimensional utilizando um modelo estrela:

- As tabelas dimensão armazenam informações descritivas.
- As tabelas fato armazenam eventos e métricas.
- Os relacionamentos serão utilizados posteriormente no Power BI.

Essa estrutura facilita análises de:

- faturamento;
- margem;
- vendas por produto;
- desempenho por loja;
- comportamento dos clientes;
- controle de estoque.