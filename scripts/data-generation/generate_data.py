# ==========================================
# Gerador de Dados Simulados
# Case 01 - Inteligência Comercial para Açougues
# CarneCerta Açougues
# ==========================================

import pandas as pd
import random
from faker import Faker
from datetime import datetime, timedelta
import os


# Configuração

fake = Faker("pt_BR")

random.seed(42)
Faker.seed(42)


# Caminho de saída

OUTPUT_PATH = "../../data/raw"


# Criar pasta caso não exista

os.makedirs(OUTPUT_PATH, exist_ok=True)


# Período dos dados

DATA_INICIAL = datetime(2025, 1, 1)
DATA_FINAL = datetime(2025, 12, 31)


print("Ambiente configurado com sucesso!")

# ==========================================
# Geração das Lojas
# ==========================================

lojas = pd.DataFrame([
    {
        "id_loja": 1,
        "nome_loja": "CarneCerta Centro",
        "cidade": "Indaiatuba",
        "regiao": "Centro"
    },
    {
        "id_loja": 2,
        "nome_loja": "CarneCerta Jardim Brasil",
        "cidade": "Campinas",
        "regiao": "Norte"
    },
    {
        "id_loja": 3,
        "nome_loja": "CarneCerta Vila Nova",
        "cidade": "Salto",
        "regiao": "Sul"
    }
])

lojas.to_csv(
    f"{OUTPUT_PATH}/lojas.csv",
    index=False,
    encoding="utf-8"
)


# ==========================================
# Geração dos Funcionários
# ==========================================

cargos = [
    "Açougueiro",
    "Atendente",
    "Caixa",
    "Gerente"
]

funcionarios = []

for i in range(1, 31):
    funcionarios.append({
        "id_funcionario": i,
        "nome_funcionario": fake.name(),
        "cargo": random.choice(cargos),
        "id_loja": random.randint(1, 3)
    })


funcionarios = pd.DataFrame(funcionarios)

funcionarios.to_csv(
    f"{OUTPUT_PATH}/funcionarios.csv",
    index=False,
    encoding="utf-8"
)


# ==========================================
# Geração dos Produtos
# ==========================================

produtos_base = [
    ("Picanha", "Bovinos", 45),
    ("Alcatra", "Bovinos", 32),
    ("Contrafilé", "Bovinos", 35),
    ("Patinho", "Bovinos", 28),
    ("Fraldinha", "Bovinos", 30),
    ("Linguiça Artesanal", "Embutidos", 18),
    ("Linguiça Toscana", "Embutidos", 15),
    ("Frango Inteiro", "Aves", 10),
    ("Peito de Frango", "Aves", 12),
    ("Costela Suína", "Suínos", 22)
]

produtos = []

for i in range(1, 51):

    produto = random.choice(produtos_base)

    custo = produto[2] + random.uniform(-2, 5)
    preco = custo * random.uniform(1.25, 1.60)

    produtos.append({
        "id_produto": i,
        "nome_produto": produto[0],
        "categoria": produto[1],
        "custo": round(custo, 2),
        "preco_venda": round(preco, 2)
    })


produtos = pd.DataFrame(produtos)

produtos.to_csv(
    f"{OUTPUT_PATH}/produtos.csv",
    index=False,
    encoding="utf-8"
)


print("Dimensões básicas geradas com sucesso!")

# ==========================================
# Geração dos Clientes
# ==========================================

clientes = []

cidades = [
    "Indaiatuba",
    "Campinas",
    "Salto",
    "Itu",
    "Sorocaba"
]

for i in range(1, 501):

    data_cadastro = DATA_INICIAL + timedelta(
        days=random.randint(0, 364)
    )

    clientes.append({
        "id_cliente": i,
        "nome_cliente": fake.name(),
        "cidade": random.choice(cidades),
        "data_cadastro": data_cadastro.strftime("%Y-%m-%d")
    })


clientes = pd.DataFrame(clientes)

clientes.to_csv(
    f"{OUTPUT_PATH}/clientes.csv",
    index=False,
    encoding="utf-8"
)


print("Clientes gerados com sucesso!")

# ==========================================
# Geração das Vendas
# ==========================================

vendas = []

for i in range(1, 5001):

    data_venda = DATA_INICIAL + timedelta(
        days=random.randint(0, 364)
    )

    vendas.append({
        "id_venda": i,
        "id_cliente": random.randint(1, 500),
        "id_loja": random.randint(1, 3),
        "id_funcionario": random.randint(1, 30),
        "id_data": int(data_venda.strftime("%Y%m%d")),
        "valor_total": 0
    })


vendas = pd.DataFrame(vendas)

vendas.to_csv(
    f"{OUTPUT_PATH}/vendas.csv",
    index=False,
    encoding="utf-8"
)


print("Vendas geradas com sucesso!")

# ==========================================
# Geração dos Itens de Venda
# ==========================================

itens_venda = []

id_item = 1

for venda_id in range(1, 5001):

    quantidade_itens = random.randint(1, 5)

    valor_total_venda = 0

    for _ in range(quantidade_itens):

        produto = produtos.sample(1).iloc[0]

        quantidade = round(
            random.uniform(0.5, 5),
            3
        )

        preco_unitario = produto["preco_venda"]

        desconto = round(
            random.uniform(0, 5),
            2
        )

        valor_item = (
            quantidade * preco_unitario
        ) - desconto

        valor_total_venda += valor_item

        itens_venda.append({
            "id_item": id_item,
            "id_venda": venda_id,
            "id_produto": int(produto["id_produto"]),
            "quantidade": quantidade,
            "preco_unitario": preco_unitario,
            "desconto": desconto
        })

        id_item += 1


    # Atualiza o valor total da venda correspondente

    vendas.loc[
        vendas["id_venda"] == venda_id,
        "valor_total"
    ] = round(valor_total_venda, 2)


itens_venda = pd.DataFrame(itens_venda)

itens_venda.to_csv(
    f"{OUTPUT_PATH}/itens_venda.csv",
    index=False,
    encoding="utf-8"
)


# Atualiza vendas com valores calculados

vendas.to_csv(
    f"{OUTPUT_PATH}/vendas.csv",
    index=False,
    encoding="utf-8"
)


print("Itens de venda gerados com sucesso!")

# ==========================================
# Geração do Estoque
# ==========================================

estoque = []

id_estoque = 1

for produto_id in produtos["id_produto"]:

    for loja_id in lojas["id_loja"]:

        quantidade = round(
            random.uniform(5, 100),
            3
        )

        perdas = round(
            random.uniform(0, 5),
            3
        )

        estoque.append({
            "id_estoque": id_estoque,
            "id_produto": int(produto_id),
            "id_loja": int(loja_id),
            "quantidade_disponivel": quantidade,
            "perdas": perdas
        })

        id_estoque += 1


estoque = pd.DataFrame(estoque)

estoque.to_csv(
    f"{OUTPUT_PATH}/estoque.csv",
    index=False,
    encoding="utf-8"
)


print("Estoque gerado com sucesso!")