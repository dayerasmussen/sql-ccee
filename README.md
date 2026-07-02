# Análise SQL — PLD Mercado de Energia CCEE

## O que é esse projeto
Análise exploratória do Preço de Liquidação das Diferenças (PLD) do mercado de energia brasileiro usando SQL.
Base: dados históricos mensais da CCEE de abril a agosto de 2013.

## Fonte dos dados
Dados Abertos CCEE — Portal de Dados Abertos da Câmara de Comercialização de Energia Elétrica.
Base já limpa do Projeto 1A (Faxina de Dados — PLD CCEE).

## O que foi feito
- Carregamento do CSV limpo no DuckDB
- 4 queries SQL exploratórias respondendo perguntas de negócio:
  1. Estatísticas por submercado (máximo, mínimo, média)
  2. Submercado com maior PLD em cada mês (com ranking)
  3. Volatilidade mensal (amplitude de variação entre regiões)
  4. Classificação de risco por período

## Ferramentas utilizadas
- Python
- DuckDB (banco de dados SQL)
- Jupyter Notebook
- VS Code

## Arquivos
- `queries.ipynb` — notebook com execução das queries
- `queries.sql` — arquivo SQL com todas as queries documentadas
- `ccee.duckdb` — banco de dados com a tabela PLD carregada