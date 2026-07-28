# Entidades do Negócio

## Cliente

Representa os consumidores que realizam compras na CarneCerta Açougues.

Principais informações:

- Identificação do cliente.
- Nome.
- Cidade.
- Data de cadastro.
- Perfil de consumo.

---

## Produto

Representa os itens comercializados pela empresa.

Principais informações:

- Código do produto.
- Nome do produto.
- Categoria.
- Tipo de carne.
- Preço de venda.
- Custo.
- Margem de lucro.

---

## Venda

Representa cada transação realizada nas unidades da empresa.

Principais informações:

- Identificação da venda.
- Data da venda.
- Cliente responsável.
- Unidade onde ocorreu.
- Funcionário responsável.
- Valor total.

---

## Item de Venda

Representa os produtos presentes em cada venda.

Principais informações:

- Produto vendido.
- Quantidade.
- Preço unitário.
- Desconto aplicado.
- Valor total do item.

---

## Loja

Representa as unidades físicas da rede.

Principais informações:

- Código da unidade.
- Nome da loja.
- Cidade.
- Região.
- Data de abertura.

---

## Funcionário

Representa os colaboradores envolvidos na operação comercial.

Principais informações:

- Código do funcionário.
- Nome.
- Cargo.
- Unidade de atuação.

---

## Estoque

Representa o controle de disponibilidade dos produtos.

Principais informações:

- Produto.
- Unidade.
- Quantidade disponível.
- Data de atualização.
- Perdas registradas.

---

## Data

Representa a dimensão temporal utilizada nas análises.

Principais informações:

- Data completa.
- Ano.
- Mês.
- Trimestre.
- Semana.
- Dia da semana.