# Modelo Conceitual de Dados

O modelo conceitual representa as principais entidades do negócio e seus relacionamentos.

## Relacionamentos

```text
Cliente
   │
   │ realiza
   ▼
Venda
   │
   │ possui
   ▼
Item de Venda
   │
   │ referencia
   ▼
Produto


Loja
   │
   │ realiza
   ▼
Venda


Funcionário
   │
   │ registra
   ▼
Venda


Produto
   │
   │ possui controle de
   ▼
Estoque


Data
   │
   │ organiza
   ▼
Venda
```

---

## Descrição dos relacionamentos

### Cliente → Venda

Um cliente pode realizar várias vendas.

Relacionamento:

```
1 Cliente → N Vendas
```

---

### Venda → Item de Venda

Uma venda pode possuir vários produtos.

Relacionamento:

```
1 Venda → N Itens de Venda
```

---

### Produto → Item de Venda

Um produto pode aparecer em várias vendas.

Relacionamento:

```
1 Produto → N Itens de Venda
```

---

### Loja → Venda

Cada venda ocorre em uma unidade da rede.

Relacionamento:

```
1 Loja → N Vendas
```

---

### Funcionário → Venda

Um funcionário pode registrar várias vendas.

Relacionamento:

```
1 Funcionário → N Vendas
```

---

### Produto → Estoque

Cada produto possui controle de estoque por unidade.

Relacionamento:

```
1 Produto → N Registros de Estoque
```

---

### Data → Venda

Cada venda está associada a uma data.

Relacionamento:

```
1 Data → N Vendas
```