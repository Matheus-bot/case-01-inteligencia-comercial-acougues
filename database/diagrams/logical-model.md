# Modelo Lógico de Dados

O modelo lógico define as tabelas, atributos principais e relacionamentos que serão utilizados na implementação do banco de dados SQL Server.

## Tabelas Principais

## Dimensões

### dim_cliente

Armazena informações dos clientes.

| Campo | Tipo | Descrição |
|---|---|---|
| id_cliente | INT | Identificador único do cliente |
| nome_cliente | VARCHAR | Nome do cliente |
| cidade | VARCHAR | Cidade do cliente |
| data_cadastro | DATE | Data de cadastro |

---

### dim_produto

Armazena informações dos produtos comercializados.

| Campo | Tipo | Descrição |
|---|---|---|
| id_produto | INT | Identificador único do produto |
| nome_produto | VARCHAR | Nome do produto |
| categoria | VARCHAR | Categoria da carne |
| custo | DECIMAL | Custo do produto |
| preco_venda | DECIMAL | Preço de venda |

---

### dim_loja

Armazena informações das unidades da rede.

| Campo | Tipo | Descrição |
|---|---|---|
| id_loja | INT | Identificador da unidade |
| nome_loja | VARCHAR | Nome da unidade |
| cidade | VARCHAR | Cidade da loja |
| regiao | VARCHAR | Região da unidade |

---

### dim_funcionario

Armazena informações dos funcionários.

| Campo | Tipo | Descrição |
|---|---|---|
| id_funcionario | INT | Identificador do funcionário |
| nome_funcionario | VARCHAR | Nome do funcionário |
| cargo | VARCHAR | Função exercida |

---

### dim_data

Tabela calendário para análises temporais.

| Campo | Tipo | Descrição |
|---|---|---|
| id_data | INT | Identificador da data |
| data_completa | DATE | Data da venda |
| ano | INT | Ano |
| mes | INT | Mês |
| dia_semana | VARCHAR | Dia da semana |

---

## Tabelas Fato

### fact_venda

Representa as transações realizadas.

| Campo | Tipo | Descrição |
|---|---|---|
| id_venda | INT | Identificador da venda |
| id_cliente | INT | Cliente da venda |
| id_loja | INT | Unidade da venda |
| id_funcionario | INT | Funcionário responsável |
| id_data | INT | Data da venda |
| valor_total | DECIMAL | Valor total da venda |

---

### fact_item_venda

Representa os produtos vendidos em cada venda.

| Campo | Tipo | Descrição |
|---|---|---|
| id_item | INT | Identificador do item |
| id_venda | INT | Venda relacionada |
| id_produto | INT | Produto vendido |
| quantidade | DECIMAL | Quantidade vendida |
| preco_unitario | DECIMAL | Valor unitário |
| desconto | DECIMAL | Desconto aplicado |

---

### fact_estoque

Representa o controle de estoque.

| Campo | Tipo | Descrição |
|---|---|---|
| id_estoque | INT | Identificador do registro |
| id_produto | INT | Produto controlado |
| id_loja | INT | Unidade |
| quantidade_disponivel | DECIMAL | Quantidade em estoque |
| perdas | DECIMAL | Perdas registradas |

---

# Relacionamentos

```text
dim_cliente
      │
      ▼
 fact_venda
      │
      ▼
fact_item_venda
      │
      ▼
 dim_produto


dim_loja ─────── fact_venda

dim_funcionario ─ fact_venda

dim_data ─────── fact_venda

dim_produto ──── fact_estoque

dim_loja ─────── fact_estoque
```

---

# Modelo Dimensional

A estrutura seguirá o modelo estrela (Star Schema), utilizando:

## Tabelas Dimensão

- dim_cliente
- dim_produto
- dim_loja
- dim_funcionario
- dim_data

## Tabelas Fato

- fact_venda
- fact_item_venda
- fact_estoque

Essa estrutura facilita análises no Power BI e melhora o desempenho das consultas analíticas.