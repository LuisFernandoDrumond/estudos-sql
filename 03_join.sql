-- TEMA: JOIN (juntar tabelas)
-- Tabelas usadas: tipos_titulo e cotacoes
-- A ligação entre elas é: cotacoes.tipo_id = tipos_titulo.id
-- Exemplos de estudo.

-- 1) Pergunta: qual é o nome de cada título que vence antes de 2029?
-- Como funciona: INNER JOIN junta as linhas das duas tabelas que têm o mesmo código de tipo.
SELECT
    t.nome,
    c.data_vencimento,
    c.taxa_compra
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
WHERE c.data_vencimento < '2029-01-01'
ORDER BY c.data_vencimento, t.nome;

-- 2) Pergunta: quais são os 5 títulos prefixados com a maior taxa?
-- Como funciona: o filtro usa uma coluna de uma tabela e a ordenação usa uma coluna da outra.
SELECT
    t.nome,
    c.data_vencimento,
    c.taxa_compra
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
WHERE t.indexador = 'Prefixado'
ORDER BY c.taxa_compra DESC
LIMIT 5;

-- 3) Pergunta: para cada tipo de título, quais vencem antes de 2029? E quais tipos não têm nenhum?
-- Como funciona: LEFT JOIN mantém todos os tipos. Quando não há título que combine, aparece NULL.
SELECT
    t.nome,
    c.data_vencimento
FROM tipos_titulo AS t
LEFT JOIN cotacoes AS c
    ON c.tipo_id = t.id
   AND c.data_vencimento < '2029-01-01'
ORDER BY t.nome, c.data_vencimento;

-- 4) Pergunta: quais tipos de título não têm nenhum vencimento antes de 2029?
-- Como funciona: depois do LEFT JOIN, IS NULL guarda só as linhas que ficaram sem par.
SELECT
    t.nome
FROM tipos_titulo AS t
LEFT JOIN cotacoes AS c
    ON c.tipo_id = t.id
   AND c.data_vencimento < '2029-01-01'
WHERE c.id IS NULL
ORDER BY t.nome;
