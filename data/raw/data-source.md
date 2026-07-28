# Origem dos Dados

## Contexto

Como a CarneCerta Açougues é uma empresa fictícia, os dados utilizados neste projeto serão simulados com base em um cenário realista de uma rede regional de açougues.

A criação dos dados seguirá regras semelhantes às encontradas em operações reais, considerando vendas, clientes, produtos, estoque e unidades.

---

# Fontes de Dados

## Dados Comerciais

Origem:

Arquivo simulado de vendas.

Informações:

- Identificação da venda.
- Cliente.
- Produtos vendidos.
- Quantidades.
- Valores.
- Data da operação.
- Unidade responsável.

---

## Cadastro de Produtos

Origem:

Arquivo simulado de produtos.

Informações:

- Código do produto.
- Nome.
- Categoria.
- Custo.
- Preço de venda.

---

## Cadastro de Clientes

Origem:

Arquivo simulado de clientes.

Informações:

- Identificação do cliente.
- Nome.
- Cidade.
- Data de cadastro.

---

## Cadastro das Unidades

Origem:

Arquivo simulado de lojas.

Informações:

- Identificação da unidade.
- Cidade.
- Região.

---

## Controle de Estoque

Origem:

Arquivo simulado de estoque.

Informações:

- Produto.
- Unidade.
- Quantidade disponível.
- Perdas registradas.

---

# Formato Inicial dos Dados

Os dados brutos serão armazenados inicialmente em arquivos CSV.

Estrutura:

```
data/
└── raw/
    ├── clientes.csv
    ├── produtos.csv
    ├── vendas.csv
    ├── itens_venda.csv
    ├── lojas.csv
    └── estoque.csv
```

---

# Observação

Os dados presentes na camada `raw` representam a origem dos dados sem tratamento.

Qualquer transformação realizada posteriormente será armazenada em camadas separadas para garantir rastreabilidade.