import pandas as pd
import os


DATA_PATH = "../../data/raw"


clientes = pd.read_csv(f"{DATA_PATH}/clientes.csv")
produtos = pd.read_csv(f"{DATA_PATH}/produtos.csv")
lojas = pd.read_csv(f"{DATA_PATH}/lojas.csv")
funcionarios = pd.read_csv(f"{DATA_PATH}/funcionarios.csv")
vendas = pd.read_csv(f"{DATA_PATH}/vendas.csv")
itens_venda = pd.read_csv(f"{DATA_PATH}/itens_venda.csv")
estoque = pd.read_csv(f"{DATA_PATH}/estoque.csv")


print("Iniciando validação de integridade...\n")


# Vendas -> Clientes

vendas_clientes_invalidos = vendas[
    ~vendas["id_cliente"].isin(clientes["id_cliente"])
]

print(f"Vendas sem cliente válido: {len(vendas_clientes_invalidos)}")


# Vendas -> Lojas

vendas_lojas_invalidas = vendas[
    ~vendas["id_loja"].isin(lojas["id_loja"])
]

print(f"Vendas sem loja válida: {len(vendas_lojas_invalidas)}")


# Vendas -> Funcionários

vendas_funcionarios_invalidos = vendas[
    ~vendas["id_funcionario"].isin(funcionarios["id_funcionario"])
]

print(f"Vendas sem funcionário válido: {len(vendas_funcionarios_invalidos)}")


# Itens -> Vendas

itens_vendas_invalidas = itens_venda[
    ~itens_venda["id_venda"].isin(vendas["id_venda"])
]

print(f"Itens sem venda válida: {len(itens_vendas_invalidas)}")


# Itens -> Produtos

itens_produtos_invalidos = itens_venda[
    ~itens_venda["id_produto"].isin(produtos["id_produto"])
]

print(f"Itens sem produto válido: {len(itens_produtos_invalidos)}")


# Estoque -> Produtos

estoque_produtos_invalidos = estoque[
    ~estoque["id_produto"].isin(produtos["id_produto"])
]

print(f"Estoque sem produto válido: {len(estoque_produtos_invalidos)}")


# Estoque -> Lojas

estoque_lojas_invalidas = estoque[
    ~estoque["id_loja"].isin(lojas["id_loja"])
]

print(f"Estoque sem loja válida: {len(estoque_lojas_invalidos)}")


print("\nValidação de integridade finalizada!")