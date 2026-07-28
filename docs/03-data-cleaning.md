# 3. Tratamento dos Dados

## Objetivo

Esta etapa tem como objetivo garantir que os dados utilizados no projeto estejam consistentes, padronizados e preparados para análise no SQL Server e Power BI.

O processo de tratamento seguirá boas práticas de qualidade de dados, considerando validações, correções e documentação das transformações realizadas.

---

# Processo de Tratamento

O tratamento dos dados seguirá as seguintes etapas:

1. Análise inicial dos dados brutos.
2. Identificação de problemas de qualidade.
3. Padronização dos campos.
4. Tratamento de valores nulos.
5. Remoção de duplicidades.
6. Validação das regras de negócio.
7. Exportação dos dados tratados.

---

# Categorias de Tratamento

## Padronização

Exemplos:

- Correção de nomes de produtos.
- Padronização de categorias.
- Uniformização de formatos de datas.
- Correção de textos com diferentes padrões.

---

## Valores Nulos

Será realizada análise dos campos vazios para identificar:

- Campos obrigatórios sem preenchimento.
- Dados que podem receber valores padrão.
- Registros que precisam ser removidos.

---

## Duplicidades

Serão avaliados registros duplicados em:

- Clientes.
- Produtos.
- Vendas.
- Estoque.

O critério de remoção será definido conforme a regra de negócio.

---

## Validação dos Dados

Após o tratamento serão realizadas validações:

- Quantidade de registros antes e depois.
- Integridade das chaves.
- Valores financeiros consistentes.
- Relacionamentos entre tabelas.

---

# Documentação das Transformações

Todas as alterações realizadas nos dados serão documentadas para garantir rastreabilidade e facilitar futuras manutenções.