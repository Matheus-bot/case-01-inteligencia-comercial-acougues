# Dicionário de Dados

## Objetivo

Este documento descreve a estrutura dos dados utilizados no projeto, apresentando as tabelas, campos, tipos de dados e suas respectivas funções dentro do modelo analítico.

---

# dim_cliente

Tabela responsável por armazenar informações dos clientes.

| Campo | Tipo | Descrição |
|---|---|---|
| id_cliente | INT | Identificador único do cliente |
| nome_cliente | VARCHAR(100) | Nome completo do cliente |
| cidade | VARCHAR(50) | Cidade de residência |
| data_cadastro | DATE | Data de entrada na base de clientes |

---

# dim_produto

Tabela responsável pelo cadastro dos produtos comercializados.

| Campo | Tipo | Descrição |
|---|---|---|
| id_produto | INT | Identificador único do produto |
| nome_produto | VARCHAR(100) | Nome comercial do produto |
| categoria | VARCHAR(50) | Categoria da carne |
| custo | DECIMAL(10,2) | Custo de aquisição do produto |
| preco_venda | DECIMAL(10,2) | Preço praticado na venda |

---

# dim_loja

Tabela responsável pelo cadastro das unidades da rede.

| Campo | Tipo | Descrição |
|---|---|---|
| id_loja | INT | Identificador da unidade |
| nome_loja | VARCHAR(100) | Nome da loja |
| cidade | VARCHAR(50) | Localização da unidade |
| regiao | VARCHAR(50) | Região atendida |

---

# dim_funcionario

Tabela responsável pelo cadastro dos funcionários.

| Campo | Tipo | Descrição |
|---|---|---|
| id_funcionario | INT | Identificador do funcionário |
| nome_funcionario | VARCHAR(100) | Nome do funcionário |
| cargo | VARCHAR(50) | Função exercida |

---

# dim_data

Tabela calendário utilizada para análises temporais.

| Campo | Tipo | Descrição |
|---|---|---|
| id_data | INT | Chave da dimensão de data |
| data_completa | DATE | Data completa da venda |
| ano | INT | Ano da operação |
| mes | INT | Mês da operação |
| dia_semana | VARCHAR(20) | Dia da semana |

---

# fact_venda

Tabela que registra as vendas realizadas.

| Campo | Tipo | Descrição |
|---|---|---|
| id_venda | INT | Identificador da venda |
| id_cliente | INT | Cliente relacionado |
| id_loja | INT | Unidade onde ocorreu a venda |
| id_funcionario | INT | Funcionário responsável |
| id_data | INT | Data da venda |
| valor_total | DECIMAL(10,2) | Valor total da venda |

---

# fact_item_venda

Tabela que detalha os produtos presentes em cada venda.

| Campo | Tipo | Descrição |
|---|---|---|
| id_item | INT | Identificador do item |
| id_venda | INT | Venda relacionada |
| id_produto | INT | Produto vendido |
| quantidade | DECIMAL(10,3) | Quantidade vendida |
| preco_unitario | DECIMAL(10,2) | Valor unitário |
| desconto | DECIMAL(10,2) | Desconto aplicado |

---

# fact_estoque

Tabela responsável pelo acompanhamento do estoque.

| Campo | Tipo | Descrição |
|---|---|---|
| id_estoque | INT | Identificador do registro |
| id_produto | INT | Produto controlado |
| id_loja | INT | Unidade responsável |
| quantidade_disponivel | DECIMAL(10,3) | Quantidade disponível |
| perdas | DECIMAL(10,3) | Quantidade perdida ou descartada |

---

# Regras de Negócio

- Cada venda deve estar vinculada a uma única loja.
- Cada venda deve possuir pelo menos um item vendido.
- Cada produto pode aparecer em diversas vendas.
- O lucro será calculado posteriormente utilizando:

```
Lucro = Preço de Venda - Custo
```

- A margem será calculada como:

```
Margem (%) = (Lucro / Preço de Venda) * 100
```

- O estoque será analisado considerando quantidade disponível e perdas registradas.