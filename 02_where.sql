-- TEMA: WHERE (filtrar linhas)
-- Tabelas usadas: tipos_titulo e cotacoes
-- Exemplos de estudo.

-- 1) Pergunta: quais títulos tinham taxa de compra acima de 15% ao ano?
-- Como funciona: WHERE deixa passar só as linhas em que a condição é verdadeira.
SELECT
    data_vencimento,
    taxa_compra
FROM cotacoes
WHERE taxa_compra > 15
ORDER BY taxa_compra DESC;

-- 2) Pergunta: quais títulos custavam menos de R$ 500 e tinham taxa acima de 7,5% ao ano?
-- Como funciona: com AND, as duas condições precisam ser verdadeiras.
SELECT
    data_vencimento,
    taxa_compra,
    pu_compra
FROM cotacoes
WHERE pu_compra < 500
  AND taxa_compra > 7.5
ORDER BY pu_compra;

-- 3) Pergunta: quais títulos vencem entre 2027 e 2029?
-- Como funciona: BETWEEN inclui os dois limites. As datas no formato AAAA-MM-DD ficam na ordem certa.
SELECT
    data_vencimento,
    taxa_compra,
    pu_compra
FROM cotacoes
WHERE data_vencimento BETWEEN '2027-01-01' AND '2029-12-31'
ORDER BY data_vencimento;

-- 4) Pergunta: quais tipos de título são ligados à Selic ou são prefixados?
-- Como funciona: IN compara a coluna com uma lista de valores (é um OR mais curto).
SELECT
    nome,
    indexador
FROM tipos_titulo
WHERE indexador IN ('Selic', 'Prefixado')
ORDER BY nome;

-- 5) Pergunta: quais tipos de título pagam juros semestrais, segundo o nome?
-- Como funciona: LIKE procura um trecho de texto; o sinal % significa "qualquer coisa".
SELECT
    nome
FROM tipos_titulo
WHERE nome LIKE '%Juros Semestrais%'
ORDER BY nome;

-- 6) Pergunta: quais tipos de título não são ligados ao IPCA e também não pagam juros semestrais?
-- Como funciona: <> significa "diferente de" e NOT inverte a condição.
SELECT
    nome,
    indexador
FROM tipos_titulo
WHERE indexador <> 'IPCA'
  AND NOT juros_semestrais = 1
ORDER BY nome;
