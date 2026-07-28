# ==========================================
# Validação Inicial dos Dados
# Case 01 - Inteligência Comercial para Açougues
# ==========================================

import pandas as pd
import os


DATA_PATH = "../../data/raw"


arquivos = [
    "clientes.csv",
    "produtos.csv",
    "lojas.csv",
    "funcionarios.csv",
    "vendas.csv",
    "itens_venda.csv",
    "estoque.csv"
]


print("Iniciando validação dos dados...\n")


for arquivo in arquivos:

    caminho = os.path.join(DATA_PATH, arquivo)

    if os.path.exists(caminho):

        df = pd.read_csv(caminho)

        print(f"Arquivo: {arquivo}")
        print(f"Registros: {len(df)}")
        print(f"Colunas: {list(df.columns)}")
        print("-" * 50)

    else:

        print(f"ERRO: {arquivo} não encontrado")


print("\nValidação finalizada!")