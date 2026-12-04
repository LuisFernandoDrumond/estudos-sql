-- TEMA: minhas consultas (escritas por mim)
-- Tabelas usadas: tipos_titulo e cotacoes

-- 1) Pergunta: quais títulos ligados ao IPCA têm taxa de compra acima de 7,8% ao ano?
--    Mostre o nome, o vencimento e a taxa de compra, da maior taxa para a menor.
-- Como funciona:
-- Foi preciso juntar as tabelas porque no SELECT havia conteúdo de duas tabelas distintas.
-- O WHERE com o AND exige que ambas as condições sejam verdadeiras para prosseguir.
-- O ORDER BY organiza, e o DESC diz que é para ficar de forma decrescente.

SELECT
    t.nome,
    c.data_vencimento,
    c.taxa_compra
FROM cotacoes AS c
INNER JOIN tipos_titulo AS t
    ON t.id = c.tipo_id
WHERE t.indexador = 'IPCA'
  AND c.taxa_compra > 7.8
ORDER BY c.taxa_compra DESC;

