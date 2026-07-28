# 1. Visão Geral

Este estudo de caso simula a atuação de um Analista de Dados na **CarneCerta Açougues**, uma rede regional composta por três unidades especializadas na comercialização de carnes bovinas, suínas e aves.

O projeto tem como objetivo transformar dados operacionais em informações estratégicas capazes de apoiar a tomada de decisão da gestão comercial. A proposta vai além da construção de dashboards, buscando identificar oportunidades de aumento de faturamento, melhoria da margem de lucro, otimização da gestão de estoque e maior compreensão do comportamento dos clientes.

Ao longo deste estudo serão aplicadas técnicas de modelagem de dados, tratamento de informações, consultas em SQL Server, análise exploratória, visualização de dados no Power BI e storytelling com dados, simulando um fluxo de trabalho próximo ao encontrado em projetos reais de Business Intelligence.

# 2. Contexto da Empresa

A **CarneCerta Açougues** é uma rede regional fictícia composta por três unidades localizadas em cidades do interior do estado de São Paulo. Seu principal negócio é a comercialização de carnes bovinas, suínas, aves e produtos complementares, atendendo consumidores finais por meio de vendas presenciais e pedidos realizados via WhatsApp.

Nos últimos anos, a empresa apresentou crescimento no volume de vendas e ampliou sua base de clientes. Entretanto, esse crescimento trouxe novos desafios relacionados à gestão comercial, controle de estoque e acompanhamento dos indicadores de desempenho.

Embora a empresa possua registros detalhados das vendas realizadas, essas informações ainda são utilizadas de forma predominantemente operacional. A ausência de análises consolidadas dificulta a identificação de oportunidades de aumento da rentabilidade, otimização do mix de produtos e melhoria na tomada de decisão.

Diante desse cenário, a diretoria decidiu investir em um projeto de Business Intelligence com o objetivo de transformar dados em informações estratégicas para apoiar decisões comerciais baseadas em evidências.
# 3. Problema de Negócio

Apesar do crescimento das vendas, a CarneCerta Açougues enfrenta dificuldades para transformar seus dados operacionais em informações estratégicas. A empresa possui registros de vendas, produtos, clientes e estoque, porém esses dados são utilizados de forma limitada e descentralizada.

Como consequência, a gestão encontra dificuldades para responder perguntas essenciais, como:

- Quais produtos realmente geram maior rentabilidade?
- Quais unidades apresentam melhor desempenho comercial?
- Existem padrões de venda relacionados ao período, sazonalidade ou perfil dos clientes?
- Quais produtos apresentam maior risco de desperdício ou ruptura de estoque?
- Quais clientes geram maior valor para a empresa?

A ausência dessas informações torna o processo de tomada de decisão mais lento e baseado na experiência dos gestores, reduzindo o potencial de crescimento sustentável da empresa.

# 4. Objetivos Estratégicos

O projeto tem como objetivo desenvolver uma solução de Business Intelligence capaz de apoiar a tomada de decisão comercial da CarneCerta Açougues por meio da análise de dados.

Objetivos específicos:

- Identificar os produtos com maior faturamento, margem e volume de vendas.
- Comparar o desempenho das três unidades da rede.
- Avaliar o comportamento de compra dos clientes.
- Analisar o desempenho das vendas ao longo do tempo.
- Identificar oportunidades de redução de desperdícios.
- Apoiar decisões relacionadas ao estoque e ao mix de produtos.
- Criar dashboards interativos para acompanhamento dos principais indicadores do negócio.

# 5. Stakeholders

Os principais stakeholders deste projeto são:

| Stakeholder | Objetivo |
|-------------|----------|
| Diretor Comercial | Acompanhar faturamento, margem e desempenho das unidades. |
| Gerente de Loja | Monitorar vendas, estoque e desempenho dos produtos. |
| Comprador | Planejar compras com base na demanda e no giro dos produtos. |
| Analista de Dados | Transformar dados em informações estratégicas para apoiar decisões. |

# 6. Pergunta Central do Projeto

Como a CarneCerta Açougues pode utilizar seus dados comerciais para aumentar a rentabilidade, otimizar a gestão de estoque e apoiar decisões estratégicas baseadas em dados?

# 7. Hipóteses de Negócio

As hipóteses abaixo serão validadas ou refutadas durante a análise dos dados:

1. As unidades apresentam desempenhos comerciais significativamente diferentes.
2. Uma pequena parcela dos produtos é responsável pela maior parte do faturamento.
3. Produtos com maior volume de vendas não são necessariamente os mais lucrativos.
4. Existem períodos do mês e da semana com maior concentração de vendas.
5. Clientes recorrentes possuem ticket médio superior aos clientes ocasionais.
6. Alguns produtos apresentam baixo giro e maior risco de desperdício.
7. O mix de produtos vendido varia entre as unidades da rede.

# 8. Indicadores de Desempenho (KPIs)

Os principais indicadores que serão acompanhados neste projeto são:

- Faturamento Total
- Lucro Total
- Margem de Lucro (%)
- Ticket Médio
- Quantidade de Vendas
- Quantidade de Itens Vendidos
- Produto Mais Vendido
- Produto Mais Rentável
- Faturamento por Unidade
- Lucro por Unidade
- Ticket Médio por Unidade
- Giro de Estoque
- Índice de Desperdício
- Número de Clientes Ativos
- Frequência Média de Compra

# 9. Escopo do Projeto

## Incluído no escopo

- Construção de uma base de dados simulada e realista.
- Modelagem de banco de dados no SQL Server.
- Tratamento e validação dos dados.
- Análise exploratória dos dados.
- Desenvolvimento de consultas SQL.
- Construção de um dashboard interativo no Power BI.
- Geração de insights e recomendações estratégicas.
- Documentação completa do projeto.

## Fora do escopo

- Previsão de vendas utilizando Machine Learning.
- Desenvolvimento de sistema web ou aplicativo.
- Integração com sistemas ERP.
- Atualização automática dos dados em tempo real.

# 10. Premissas e Limitações

## Premissas

- Os dados utilizados serão simulados, porém baseados em cenários reais de uma rede de açougues.
- Todas as unidades seguirão o mesmo padrão de cadastro de produtos e clientes.
- Os indicadores serão calculados considerando dados consistentes e após o tratamento das informações.

## Limitações

- O projeto não utilizará dados reais de empresas.
- Os resultados representam um estudo de caso e não devem ser interpretados como dados de uma operação real.
- As recomendações serão baseadas exclusivamente nos dados disponíveis no projeto.
