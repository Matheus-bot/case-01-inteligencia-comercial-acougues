# Tratamento dos Dados

## Objetivo

Garantir que os dados utilizados no projeto estejam consistentes, confiáveis e preparados para análise.

---

# Processo Realizado

## 1. Geração dos Dados

Os dados foram simulados para representar uma rede regional de açougues.

Foram criados:

- Clientes
- Produtos
- Lojas
- Funcionários
- Vendas
- Itens de Venda
- Estoque

---

# 2. Validação Inicial

Foi realizada uma validação estrutural dos arquivos.

Verificações:

- Existência dos arquivos CSV;
- Quantidade de registros;
- Estrutura das colunas.

Resultado:

Todos os arquivos foram encontrados corretamente.

---

# 3. Qualidade dos Dados

Foram realizadas análises de:

## Valores Nulos

Resultado:

- Nenhum valor nulo encontrado.

## Duplicidades

Resultado:

- Nenhum registro duplicado encontrado.

---

# 4. Integridade dos Dados

Foram validados os relacionamentos:

- Venda → Cliente
- Venda → Loja
- Venda → Funcionário
- Item Venda → Venda
- Item Venda → Produto
- Estoque → Produto
- Estoque → Loja

Resultado:

Todos os relacionamentos estão íntegros.

---

# Ferramentas Utilizadas

- Python
- Pandas
- Faker

---

# Resultado Final

A base de dados foi validada e está pronta para as próximas etapas de análise e modelagem.

Status:

✅ Dados preparados para análise