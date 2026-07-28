# ==========================================
# Data Quality Check
# Case 01 - Inteligência Comercial para Açougues
# ==========================================

import pandas as pd
import os


DATA_PATH = "../../data/raw"


arquivos = {
    "clientes": "clientes.csv",
    "produtos": "produtos.csv",
    "lojas": "lojas.csv",
    "funcionarios": "funcionarios.csv",
    "vendas": "vendas.csv",
    "itens_venda": "itens_venda.csv",
    "estoque": "estoque.csv"
}


print("Iniciando análise de qualidade dos dados...\n")


for nome, arquivo in arquivos.items():

    caminho = os.path.join(DATA_PATH, arquivo)

    df = pd.read_csv(caminho)

    print(f"===== {nome.upper()} =====")

    # Valores nulos

    nulos = df.isnull().sum()

    total_nulos = nulos.sum()

    print(f"Valores nulos: {total_nulos}")


    # Duplicidades

    duplicados = df.duplicated().sum()

    print(f"Registros duplicados: {duplicados}")


    # Quantidade de registros

    print(f"Total registros: {len(df)}")

    print("-" * 40)


print("\nVerificação finalizada!")