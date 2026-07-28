# Regras de Qualidade dos Dados

## Objetivo

Definir critérios de validação para garantir que os dados utilizados nas análises estejam completos, consistentes e confiáveis.

---

# Regras Gerais

## Integridade das Chaves

As chaves primárias devem:

- Ser únicas.
- Não possuir valores nulos.
- Identificar apenas um registro.

Exemplo:

Um cliente não pode possuir dois `id_cliente` iguais.

---

# Clientes

Validações:

- Nome do cliente não pode ser vazio.
- Data de cadastro deve ser válida.
- Cidade deve estar preenchida.

---

# Produtos

Validações:

- Todo produto deve possuir categoria.
- Custo deve ser maior que zero.
- Preço de venda deve ser maior que o custo.
- Nome do produto deve ser único.

---

# Vendas

Validações:

- Toda venda deve possuir uma data.
- Toda venda deve estar vinculada a uma loja.
- Toda venda deve possuir pelo menos um item.
- Valor total deve ser maior que zero.

---

# Itens de Venda

Validações:

- Quantidade vendida deve ser maior que zero.
- Produto deve existir no cadastro.
- Venda relacionada deve existir.
- Valor do item deve ser calculado corretamente.

Regra:

```
Valor Item = Quantidade × Preço Unitário - Desconto
```

---

# Estoque

Validações:

- Quantidade disponível não pode ser negativa.
- Produto deve existir no cadastro.
- Unidade deve existir no cadastro.

---

# Tratamento de Dados Ausentes

Quando forem encontrados valores nulos:

- Avaliar a importância do campo.
- Preencher quando existir uma regra de negócio.
- Remover registros quando não houver possibilidade de correção.

---

# Controle de Duplicidade

Serão verificadas duplicidades em:

- Clientes.
- Produtos.
- Vendas.
- Estoque.

A remoção seguirá regras específicas para cada entidade.

---

# Validação Final

Após o tratamento serão avaliados:

- Quantidade inicial de registros.
- Quantidade final de registros.
- Registros descartados.
- Alterações realizadas.
- Consistência dos relacionamentos.