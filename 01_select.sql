-- TEMA: SELECT (escolher e organizar colunas)
-- Tabelas usadas: tipos_titulo e cotacoes
-- Exemplos de estudo.

-- 1) Pergunta: quais tipos de título existem e qual é o indexador de cada um?
-- Como funciona: SELECT escolhe as colunas, FROM indica a tabela e ORDER BY ordena.
SELECT
    nome,
    indexador
FROM tipos_titulo
ORDER BY indexador, nome;

-- 2) Pergunta: quais indexadores aparecem na tabela, sem repetição?
-- Como funciona: DISTINCT remove os valores repetidos.
SELECT DISTINCT
    indexador
FROM tipos_titulo
ORDER BY indexador;

-- 3) Pergunta: quais são os 5 títulos com o vencimento mais próximo?
-- Como funciona: ORDER BY coloca as datas em ordem crescente e LIMIT corta o resultado.
SELECT
    data_vencimento,
    taxa_compra,
    pu_compra
FROM cotacoes
ORDER BY data_vencimento, pu_compra
LIMIT 5;

-- 4) Pergunta: quais são os 5 títulos com o preço de compra mais alto?
-- Como funciona: AS dá um nome mais claro à coluna e DESC ordena do maior para o menor.
SELECT
    data_vencimento,
    pu_compra AS preco_em_reais
FROM cotacoes
ORDER BY pu_compra DESC
LIMIT 5;

-- 5) Pergunta: em quais títulos a diferença entre o preço de compra e o de venda é maior?
-- Como funciona: a consulta calcula uma coluna nova e ROUND arredonda para 2 casas.
SELECT
    data_vencimento,
    pu_compra,
    pu_venda,
    ROUND(pu_compra - pu_venda, 2) AS diferenca
FROM cotacoes
ORDER BY diferenca DESC
LIMIT 5;
