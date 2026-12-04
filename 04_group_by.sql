-- TEMA: GROUP BY (agrupar e resumir)
-- Tabelas usadas: tipos_titulo e cotacoes
-- Exemplos de estudo.

-- 1) Pergunta: quantos títulos existem de cada tipo?
-- Como funciona: GROUP BY cria um grupo por tipo e COUNT conta as linhas de cada grupo.
SELECT
    t.nome,
    COUNT(*) AS quantidade
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
GROUP BY t.id, t.nome
ORDER BY quantidade DESC, t.nome;

-- 2) Pergunta: qual é a taxa média de compra em cada indexador?
-- Como funciona: AVG calcula a média de cada grupo.
-- Cuidado ao comparar: no Prefixado a taxa é o rendimento anual completo; no IPCA e no IGP-M ela é
-- o rendimento acima da inflação; na Selic é um pequeno acréscimo em relação à taxa Selic.
SELECT
    t.indexador,
    COUNT(*) AS quantidade,
    ROUND(AVG(c.taxa_compra), 2) AS taxa_media
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
GROUP BY t.indexador
ORDER BY taxa_media DESC;

-- 3) Pergunta: qual é o menor e o maior preço de compra em cada tipo?
-- Como funciona: MIN e MAX pegam o menor e o maior valor de cada grupo.
SELECT
    t.nome,
    MIN(c.pu_compra) AS menor_preco,
    MAX(c.pu_compra) AS maior_preco
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
GROUP BY t.id, t.nome
ORDER BY t.nome;

-- 4) Pergunta: quais tipos têm mais de 5 títulos?
-- Como funciona: WHERE filtra linhas antes de agrupar; HAVING filtra os grupos já formados.
SELECT
    t.nome,
    COUNT(*) AS quantidade
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
GROUP BY t.id, t.nome
HAVING COUNT(*) > 5
ORDER BY quantidade DESC, t.nome;

-- 5) Pergunta: em quais anos vencem mais títulos?
-- Como funciona: SUBSTR pega os 4 primeiros caracteres da data (o ano) e esse valor vira o grupo.
SELECT
    SUBSTR(data_vencimento, 1, 4) AS ano,
    COUNT(*) AS quantidade
FROM cotacoes
GROUP BY ano
ORDER BY quantidade DESC, ano
LIMIT 5;
