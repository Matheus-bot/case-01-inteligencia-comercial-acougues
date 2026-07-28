# 1. Planejamento Técnico

## Objetivo

Este documento descreve a arquitetura técnica do projeto, as ferramentas utilizadas, o fluxo dos dados e a organização do ambiente de desenvolvimento.

O objetivo é garantir uma estrutura organizada, escalável e alinhada às boas práticas de projetos de Business Intelligence.

# 2. Planejamento Técnico

## Objetivo

Este documento descreve a arquitetura técnica do projeto, as ferramentas utilizadas, o fluxo de dados, a organização do ambiente de desenvolvimento e as convenções adotadas durante o desenvolvimento do estudo de caso.

O objetivo é garantir um projeto organizado, reproduzível e alinhado às boas práticas de Business Intelligence.

---

# Arquitetura da Solução

O projeto seguirá uma arquitetura em camadas, separando os dados desde sua origem até a geração dos dashboards.

```text
Dados Simulados (Excel/CSV)
            │
            ▼
      data/raw
            │
            ▼
Tratamento e Padronização
            │
            ▼
   SQL Server Database
            │
            ▼
Consultas SQL (Views)
            │
            ▼
       Power BI
            │
            ▼
Dashboard Executivo
            │
            ▼
Insights e Recomendações
```

---

# Ferramentas Utilizadas

| Ferramenta | Finalidade |
|------------|------------|
| Excel | Criação e validação dos dados simulados |
| SQL Server | Armazenamento e gerenciamento dos dados |
| SQL Server Management Studio (SSMS) | Administração do banco e execução das consultas |
| Power BI Desktop | Construção do dashboard |
| Visual Studio Code | Documentação e scripts |
| Git | Versionamento |
| GitHub | Hospedagem e portfólio do projeto |

---

# Estrutura do Projeto

```text
case-01-inteligencia-comercial-acougues
│
├── dashboards
├── data
│   ├── external
│   ├── processed
│   └── raw
│
├── docs
├── excel
├── images
├── powerbi
├── scripts
├── sql
│
├── .gitignore
├── LICENSE
└── README.md
```

---

# Fluxo dos Dados

O fluxo de processamento seguirá as seguintes etapas:

1. Criação dos dados simulados no Excel.
2. Armazenamento dos arquivos em `data/raw`.
3. Tratamento e padronização dos dados.
4. Importação para o SQL Server.
5. Desenvolvimento das consultas SQL.
6. Construção do modelo dimensional.
7. Desenvolvimento do dashboard no Power BI.
8. Geração dos insights.
9. Elaboração das recomendações estratégicas.

---

# Fluxo de Desenvolvimento

O projeto será desenvolvido na seguinte sequência:

1. Planejamento do negócio.
2. Planejamento técnico.
3. Modelagem dos dados.
4. Criação da base de dados.
5. Tratamento dos dados.
6. Desenvolvimento das consultas SQL.
7. Análise exploratória.
8. Construção do dashboard.
9. Storytelling.
10. Recomendações.
11. Documentação.
12. Publicação no GitHub.
13. Publicação no LinkedIn.

---

# Convenções do Projeto

## Nomeação de arquivos

- Letras minúsculas.
- Separação por hífen (`-`).
- Sem espaços.
- Sem acentos.

Exemplo:

```text
01-business-understanding.md
```

---

## Nomeação de tabelas

Prefixo:

- dim_ → Dimensões
- fact_ → Fatos

Exemplos:

```text
dim_produto
dim_cliente
dim_loja
dim_data

fact_vendas
```

---

## Nomeação de Views

```text
vw_vendas_mensais
vw_produtos_rentabilidade
```

---

## Nomeação de Procedures

```text
sp_importar_vendas
```

---

## Nomeação de Scripts SQL

```text
01-create-database.sql
02-create-tables.sql
03-insert-data.sql
04-views.sql
05-analysis.sql
```

---

# Boas Práticas

Durante todo o projeto serão adotadas as seguintes práticas:

- Documentação de todas as etapas.
- Commits pequenos e descritivos.
- Versionamento contínuo.
- Separação entre dados brutos e tratados.
- Modelagem dimensional para BI.
- Dashboards orientados ao negócio.
- Storytelling baseado em evidências.
- Recomendações fundamentadas nos dados.

---

# Resultado Esperado

Ao final do projeto será entregue uma solução completa de Business Intelligence contendo:

- Banco de dados relacional.
- Scripts SQL documentados.
- Modelo dimensional.
- Dashboard executivo.
- Documentação técnica.
- Insights de negócio.
- Recomendações estratégicas.
- Repositório profissional no GitHub.