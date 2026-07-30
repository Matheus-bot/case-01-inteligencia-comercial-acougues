# Análise Exploratória dos Dados

## Objetivo

Analisar os dados da rede de açougues para identificar padrões, oportunidades e problemas de negócio.

---

# Estrutura da Análise

## 1. Faturamento

- Receita total
- Ticket médio
- Receita por loja

---

## 2. Produtos

- Produtos mais vendidos
- Produtos com maior receita
- Categorias com maior faturamento

---

## 3. Clientes

- Clientes mais valiosos
- Distribuição por cidade

---

## 4. Lojas

- Ranking de faturamento
- Ranking por quantidade de vendas

---

## 5. Estoque

- Produtos com menor estoque
- Produtos com maiores perdas

---

# Insights

## Insight 1 — Visão Geral do Faturamento

### Resultados

- Receita total: R$ 1.431.748,94
- Ticket médio: R$ 286,35

### Análise

A rede apresentou um faturamento superior a R$ 1,4 milhão no período analisado, com um ticket médio de aproximadamente R$ 286 por venda.

Esse resultado indica que cada venda gera um valor médio relativamente elevado, característica comum em estabelecimentos especializados como açougues, onde um único cliente costuma adquirir diversos produtos na mesma compra.

---
## Insight 2 — Desempenho das Lojas

### Receita

| Loja | Receita |
|------|---------:|
| Jardim Brasil | R$ 494.831,68 |
| Vila Nova | R$ 478.961,01 |
| Centro | R$ 457.956,25 |

### Quantidade de vendas

| Loja | Vendas |
|------|--------:|
| Jardim Brasil | 1.714 |
| Vila Nova | 1.679 |
| Centro | 1.607 |

### Análise

A unidade Jardim Brasil apresentou o melhor desempenho tanto em faturamento quanto em quantidade de vendas.

Apesar disso, a diferença entre as três unidades é relativamente pequena, indicando uma distribuição equilibrada das vendas entre as lojas da rede.

Essa característica reduz a dependência de uma única unidade e demonstra um desempenho comercial consistente.


## Insight 3 — Desempenho dos Produtos

### Produtos mais vendidos (Quantidade)

| Produto | Quantidade Vendida |
|---------|-------------------:|
| Alcatra | 7.592 |
| Frango Inteiro | 5.852 |
| Peito de Frango | 5.613 |
| Fraldinha | 5.058 |
| Patinho | 4.905 |

### Produtos com maior receita

| Produto | Receita |
|---------|---------:|
| Alcatra | R$ 342.121,42 |
| Fraldinha | R$ 230.617,42 |
| Picanha | R$ 207.087,85 |
| Patinho | R$ 202.393,44 |
| Peito de Frango | R$ 116.625,71 |

### Receita por Categoria

| Categoria | Receita |
|-----------|---------:|
| Bovinos | R$ 982.220,13 |
| Aves | R$ 203.789,91 |
| Embutidos | R$ 137.360,08 |
| Suínos | R$ 108.379,01 |

### Análise

Os produtos bovinos dominam o faturamento da empresa, representando a maior parte da receita gerada no período.

A Alcatra se destaca tanto em volume vendido quanto em receita, sendo o principal produto.

Embora o Frango Inteiro esteja entre os itens mais vendidos em quantidade, sua receita é significativamente menor quando comparada aos cortes bovinos, indicando um preço médio inferior.

Esse comportamento mostra que volume de vendas e faturamento não são necessariamente proporcionais, reforçando a importância de analisar ambas as métricas para apoiar decisões comerciais.

## Insight 4 — Perfil dos Clientes

### Clientes com maior faturamento

| Cliente | Total Gasto | Compras |
|---------|------------:|---------:|
| Ryan Cunha | R$ 9.794,10 | 21 |
| Thomas Santos | R$ 7.245,85 | 22 |
| Ísis Andrade | R$ 6.372,75 | 19 |
| Esther Pinto | R$ 6.318,66 | 20 |
| Bernardo Rocha | R$ 5.933,79 | 17 |

### Distribuição de Clientes por Cidade

| Cidade | Clientes |
|--------|----------:|
| Itu | 112 |
| Campinas | 103 |
| Indaiatuba | 98 |
| Salto | 98 |
| Sorocaba | 89 |

### Clientes com maior Ticket Médio

| Cliente | Ticket Médio | Compras |
|---------|-------------:|---------:|
| Ravi Lucca Sales | R$ 538,44 | 6 |
| Maria Helena Machado | R$ 463,52 | 9 |
| Arthur Gabriel Farias | R$ 459,88 | 6 |
| Sr. Vitor Hugo Vasco | R$ 447,48 | 4 |
| Letícia Pastor | R$ 437,94 | 9 |

### Clientes com maior frequência de compras

| Cliente | Compras |
|---------|---------:|
| Thomas Santos | 22 |
| Ryan Cunha | 21 |
| Luiz Gustavo | 21 |
| Raquel Mendes | 20 |
| Esther Pinto | 20 |

### Análise

Os clientes com maior faturamento realizaram entre 17 e 22 compras, indicando que a fidelização possui papel importante na geração de receita.

A cidade de Itu concentra a maior quantidade de clientes cadastrados, seguida por Campinas, sugerindo maior presença da empresa nessas regiões.

Também foi possível identificar clientes com ticket médio elevado. Mesmo realizando menos compras que outros consumidores, eles geram maior receita por transação, tornando-se candidatos ideais para ações de relacionamento e programas de fidelização.

### Análise complementar

Observou-se que os clientes mais frequentes não são exatamente os mesmos clientes com maior ticket médio. Isso demonstra a existência de perfis de consumo distintos:

- Clientes recorrentes, que compram com maior frequência e contribuem para um fluxo constante de receita.
- Clientes de alto ticket, que realizam menos compras, porém com maior valor por transação.

Essa segmentação permite desenvolver estratégias comerciais específicas para cada perfil, como programas de fidelidade para clientes recorrentes e campanhas premium para clientes de alto valor.



## Insight 5 — Gestão de Estoque

### Produtos com menor estoque

| Produto | Estoque |
|---------|---------:|
| Linguiça Toscana | 526,913 |
| Picanha | 568,022 |
| Costela Suína | 597,600 |
| Linguiça Artesanal | 668,271 |
| Fraldinha | 855,363 |

### Produtos com maiores perdas

| Produto | Perdas |
|---------|--------:|
| Alcatra | 59,268 |
| Frango Inteiro | 56,359 |
| Peito de Frango | 51,154 |
| Patinho | 51,087 |
| Fraldinha | 40,547 |

### Estoque por Categoria

| Categoria | Estoque |
|-----------|---------:|
| Bovinos | 3.737,722 |
| Aves | 2.351,818 |
| Embutidos | 1.195,148 |
| Suínos | 597,600 |

### Produtos com maior percentual de perdas

| Produto | % Perda |
|---------|---------:|
| Picanha | 5,74% |
| Patinho | 5,27% |
| Costela Suína | 5,24% |
| Frango Inteiro | 4,91% |
| Fraldinha | 4,53% |

### Análise

A categoria Bovinos concentra o maior volume de estoque da empresa, refletindo sua importância no faturamento. Entretanto, também reúne alguns dos produtos com maiores índices de perdas, como Picanha, Patinho e Fraldinha.

Os resultados sugerem que produtos de maior valor agregado exigem um controle mais rigoroso de estoque para minimizar desperdícios e preservar a margem de lucro.

# Recomendações

> As recomendações serão elaboradas ao final da análise exploratória.