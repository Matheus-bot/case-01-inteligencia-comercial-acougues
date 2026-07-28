# Diagrama do Banco de Dados

O diagrama abaixo representa o modelo dimensional utilizado no projeto.

```mermaid
erDiagram

    DIM_CLIENTE {
        int id_cliente PK
        varchar nome_cliente
        varchar cidade
        date data_cadastro
    }

    DIM_PRODUTO {
        int id_produto PK
        varchar nome_produto
        varchar categoria
        decimal custo
        decimal preco_venda
    }

    DIM_LOJA {
        int id_loja PK
        varchar nome_loja
        varchar cidade
        varchar regiao
    }

    DIM_FUNCIONARIO {
        int id_funcionario PK
        varchar nome_funcionario
        varchar cargo
    }

    DIM_DATA {
        int id_data PK
        date data_completa
        int ano
        int mes
        varchar dia_semana
    }

    FACT_VENDA {
        int id_venda PK
        int id_cliente FK
        int id_loja FK
        int id_funcionario FK
        int id_data FK
        decimal valor_total
    }

    FACT_ITEM_VENDA {
        int id_item PK
        int id_venda FK
        int id_produto FK
        decimal quantidade
        decimal preco_unitario
        decimal desconto
    }

    FACT_ESTOQUE {
        int id_estoque PK
        int id_produto FK
        int id_loja FK
        decimal quantidade_disponivel
        decimal perdas
    }


    DIM_CLIENTE ||--o{ FACT_VENDA : realiza

    DIM_LOJA ||--o{ FACT_VENDA : possui

    DIM_FUNCIONARIO ||--o{ FACT_VENDA : registra

    DIM_DATA ||--o{ FACT_VENDA : ocorre

    FACT_VENDA ||--o{ FACT_ITEM_VENDA : possui

    DIM_PRODUTO ||--o{ FACT_ITEM_VENDA : vendido

    DIM_PRODUTO ||--o{ FACT_ESTOQUE : controla

    DIM_LOJA ||--o{ FACT_ESTOQUE : armazena
```

---

# Observação

O modelo segue o padrão **Star Schema (Modelo Estrela)**:

- Dimensões → informações descritivas.
- Fatos → acontecimentos e métricas.

Esse modelo será utilizado posteriormente no Power BI para criação dos relacionamentos e medidas DAX.