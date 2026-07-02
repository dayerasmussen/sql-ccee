-- Projeto: Análise de PLD — Mercado de Energia CCEE (2013)
-- Arquivo: queries.sql
-- Descrição: Queries SQL pra análise do Preço de Liquidação das Diferenças

-- Query 1: Estatísticas por submercado (máximo, mínimo, média)
SELECT 
    submercado,
    MAX(pld_final_medio) as pld_maximo,
    MIN(pld_final_medio) as pld_minimo,
    AVG(pld_final_medio) as pld_medio
FROM pld
GROUP BY submercado
ORDER BY pld_maximo DESC;

-- Query 2: Submercado com maior PLD em cada mês
WITH ranked AS (
    SELECT 
        mes_referencia,
        submercado,
        pld_final_medio,
        RANK() OVER (PARTITION BY mes_referencia ORDER BY pld_final_medio DESC) as ranking
    FROM pld
)
SELECT mes_referencia, submercado, pld_final_medio
FROM ranked
WHERE ranking = 1
ORDER BY mes_referencia;

-- Query 3: Volatilidade mensal (amplitude de variação)
SELECT 
    mes_referencia,
    COUNT(*) as num_submercados,
    AVG(pld_final_medio) as pld_medio_mes,
    MAX(pld_final_medio) - MIN(pld_final_medio) as amplitude
FROM pld
GROUP BY mes_referencia
ORDER BY amplitude DESC;

-- Query 4: Classificação de risco por período
SELECT 
    mes_referencia,
    submercado,
    pld_final_medio,
    CASE 
        WHEN pld_final_medio > 400 THEN 'Crise'
        WHEN pld_final_medio > 300 THEN 'Risco Alto'
        WHEN pld_final_medio > 200 THEN 'Risco Moderado'
        ELSE 'Estável'
    END as nivel_risco
FROM pld
ORDER BY pld_final_medio DESC
LIMIT 20;