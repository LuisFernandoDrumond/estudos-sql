# 🗂️ Estudos de SQL

Consultas SQL comentadas em português, organizadas por tema, usando uma amostra de dados públicos do Tesouro Direto.

> Versão inicial criada com apoio do Claude (IA). Estou estudando e evoluindo as consultas.

## Temas

| Arquivo | Tema | O que é praticado |
|---|---|---|
| [01_select.sql](01_select.sql) | `SELECT` | colunas, `DISTINCT`, `AS`, `ORDER BY`, `LIMIT` e cálculos |
| [02_where.sql](02_where.sql) | `WHERE` | comparações, `AND`, `NOT`, `BETWEEN`, `IN` e `LIKE` |
| [03_join.sql](03_join.sql) | `JOIN` | `INNER JOIN`, `LEFT JOIN` e `IS NULL` |
| [04_group_by.sql](04_group_by.sql) | `GROUP BY` | `COUNT`, `AVG`, `MIN`, `MAX`, `HAVING` e `SUBSTR` |
| [minhas_consultas.sql](minhas_consultas.sql) | Prática própria | consulta escrita por mim, com `INNER JOIN`, `WHERE`, `AND` e `ORDER BY` |

## Como rodar

É preciso ter o Python 3 (testado na versão 3.14). Não há bibliotecas para instalar: o SQLite já vem com o Python.

No Windows:

```powershell
py executar.py
```

Para rodar só um tema:

```powershell
py executar.py 03_join.sql
```

No Linux ou macOS, troque `py` por `python3`.

O script cria o banco na memória a partir de [dados/criar_banco.sql](dados/criar_banco.sql), executa cada consulta e mostra o resultado no terminal.

## As tabelas

| Tabela | Colunas |
|---|---|
| `tipos_titulo` | `id`, `nome`, `indexador`, `juros_semestrais` |
| `cotacoes` | `id`, `tipo_id`, `data_base`, `data_vencimento`, `taxa_compra`, `taxa_venda`, `pu_compra`, `pu_venda` |

A coluna `cotacoes.tipo_id` aponta para `tipos_titulo.id`. `PU` significa preço unitário.

## Exemplo de resultado

Quantidade de títulos e taxa média de compra por indexador ([04_group_by.sql](04_group_by.sql), consulta 2):

```text
indexador | quantidade | taxa_media
----------+------------+-----------
Prefixado | 11         | 14.91
IGP-M     | 1          | 7.63
IPCA      | 42         | 7.62
Selic     | 4          | 0.06
```

As taxas de indexadores diferentes não são diretamente comparáveis: cada uma é aplicada sobre uma base diferente.

## Sobre os dados

- Fonte: [Tesouro Transparente, Taxas dos Títulos Ofertados pelo Tesouro Direto](https://www.tesourotransparente.gov.br/ckan/dataset/taxas-dos-titulos-ofertados-pelo-tesouro-direto)
- Recorte: um único dia (19/11/2026), com 58 títulos de 8 tipos
- Material de estudo, sem recomendação de investimento

## Licença

O código está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE). Os dados pertencem à fonte indicada acima.
