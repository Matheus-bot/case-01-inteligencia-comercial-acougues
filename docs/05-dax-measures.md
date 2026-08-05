# Medidas DAX

## Visão Geral

Este documento descreve todas as medidas DAX criadas para o projeto **Caso 01 – Inteligência Comercial para Açougues**.

O objetivo é documentar a camada semântica do modelo do Power BI, facilitando a compreensão, a manutenção e a evolução dos dashboards.

---

# Medidas de KPI

## Receita Total

**Objetivo**

Calcula a receita total da empresa.

**Fórmula**

```DAX
Total Revenue =
SUM(fato_vendas[valor_total])
```

**Explicação**

Soma todos os valores de venda.

**Formato**

- Moeda (R$)
- 2 casas decimais

---

## Total de Vendas

**Objetivo**

Conta o número total de vendas.

**Fórmula**

```DAX
Total Sales =
COUNT(fato_vendas[id_venda])
```

**Explicação**

Conta todas as vendas registradas na tabela fato.

**Formato**

- Número Inteiro

---

## Ticket Médio

**Objetivo**

Calcula a receita média por venda.

**Fórmula**

```DAX
Average Ticket =
DIVIDE(
[Total Revenue],
[Total Sales]
)
```

**Explicação**

Utiliza `DIVIDE()` para dividir a receita pelo total de vendas de forma segura.

**Formato**

- Moeda (R$)

---

## Clientes Ativos

**Objetivo**

Conta o número de clientes únicos.

**Fórmula**

```DAX
Active Customers =
DISTINCTCOUNT(fato_vendas[id_cliente])
```

**Explicação**

Conta apenas os IDs de cliente distintos.

**Formato**

- Número Inteiro

---

## Quantidade Vendida

**Objetivo**

Calcula a quantidade total de produtos vendidos.

**Fórmula**

```DAX
Quantity Sold =
SUM(fato_itens_venda[quantidade])
```

**Formato**

- Número Inteiro

---

# Medidas Comerciais

## Receita por Loja

**Fórmula**

```DAX
Revenue by Store =
SUM(fato_vendas[valor_total])
```

**Objetivo**

Retorna a receita de acordo com o contexto atual da loja. **Formatar**

- Moeda (R$)

---

## Vendas por loja

```DAX
Vendas por loja =
COUNT(fato_vendas[id_venda])
```

**Formatar**

- Número inteiro

---

## Ticket Médio por Loja

```DAX
Ticket Médio por Loja =
DIVIDIR( 
[Receita por loja], 
[Vendas por loja]
)
```

**Formatar**

- Moeda (R$)

---

## Participação na receita (%)

```DAX
Participação na receita (%) =
DIVIDIR( 
[Receita por loja], 
CALCULAR( 
[Receita total], 
TODOS(dim_loja) 
)
)
```

**Propósito**

Mostra a participação de cada loja no faturamento total.

**Formatar**

- Porcentagem (%)

---

## Receita cumulativa

```DAX
Receita acumulada =
CALCULAR( 
[Receita total], 
FILTRO( 
TODOS(fato_vendas), 
fato_vendas[id_venda] <= MAX(fato_vendas[id_venda]) 
)
)
```

**Formatar**

- Moeda (R$)

---

# Medidas do Produto

## Receita por produto

```DAX
Receita por produto =
SUMX( 
fato_itens_venda, 
fato_itens_venda[quantidade] * 
fato_itens_venda[preco_unitario] 
- 
fato_itens_venda[desconto]
)
```

**Explicação**

Calcula a receita linha por linha antes de somar.

**Formato**

- Moeda (R$)

---

## Quantidade Vendida por Produto

```DAX
Quantity Sold by Product =
SUM(fato_itens_venda[quantidade])
```

**Formato**

- Número Inteiro

---

## Preço Médio do Produto

```DAX
Average Product Price =
AVERAGE(fato_itens_venda[preco_unitario])
```

**Formato**

- Moeda (R$)

---

## Desconto Total

```DAX
Total Discount =
SUM(fato_itens_venda[desconto])
```

**Formato**

- Moeda (R$)

---

## Receita Líquida

```DAX
Net Revenue =
[Revenue by Product]
-
[Total Discount]
```

**Formato**

- Moeda (R$)

---

## Participação do Produto (%)

```DAX
Product Share (%) =
DIVIDE(
[Revenue by Product],
CALCULATE(
[Revenue by Product],
ALL(dim_produtos)
)
)
```

**Formato**

- Porcentagem (%)

---

# Medidas de Cliente

## Compras por Cliente

```DAX
Purchases by Customer =
COUNT(fato_vendas[id_venda])
```

**Formato**

- Número Inteiro

---

## Gasto do Cliente

```DAX
Customer Spending =
SUM(fato_vendas[valor_total])
```

**Formato**

- Moeda (R$)

---

## Ticket Médio por Cliente

```DAX
Average Ticket by Customer =
DIVIDE(
[Customer Spending],
[Purchases by Customer]
)
```

**Formato**

- Moeda (R$)

---

## Participação do Cliente (%)

```DAX
Customer Share (%) =
DIVIDE(
[Customer Spending],
CALCULATE(
[Total Revenue],
ALL(dim_clientes)
)
)
```

**Formato**

- Porcentagem (%)

---

## Média de Compras por Cliente

```DAX
Average Purchases per Customer =
DIVIDE(
[Total Sales],
[Active Customers]
)
```

**Formato**

- Número Decimal

---

# Medidas de Estoque

## Disponível Estoque

```DAX
Estoque Disponível =
SUM(fato_estoque[quantidade_disponivel])
```

**Formato**

- Número Decimal

---

## Perda Total

```DAX
Perda Total =
SUM(fato_estoque[perdas])
```

**Formato**

- Número Decimal

---

## Estoque Total

```DAX
Estoque Total =
[Estoque Disponível]
+
[Perda Total]
```

**Formato**

- Número Decimal

---

## Percentual de Perda

```DAX
Percentual de Perda =
DIVIDE(
[Perda Total],
[Estoque Total],
0
)
```

**Formato**

- Porcentagem (%)

---

## Produtos em Estoque

```DAX
Produtos em Estoque =
DISTINCTCOUNT(fato_estoque[id_produto])
```

**Formato**

- Número Inteiro

---

## Estoque Médio

```DAX
Estoque Médio =
AVERAGE(fato_estoque[quantidade_disponivel])
```

**Formato**

- Decimal
Enviar feedback
Use as setas para ver a tradução completa.
Pressione a tecla Tab para ver as ações