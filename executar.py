"""Monta o banco de estudo na memória e executa as consultas deste repositório.

Uso:
    py executar.py                 executa os quatro temas
    py executar.py 03_join.sql     executa apenas um arquivo
"""
import sqlite3
import sys
from pathlib import Path

PASTA = Path(__file__).resolve().parent
TEMAS = ["01_select.sql", "02_where.sql", "03_join.sql", "04_group_by.sql"]


def criar_banco():
    """Cria as tabelas e carrega os dados em um banco temporário."""
    banco = sqlite3.connect(":memory:")
    script = (PASTA / "dados" / "criar_banco.sql").read_text(encoding="utf-8")
    banco.executescript(script)
    return banco


def separar_consultas(texto):
    """Divide o arquivo em consultas completas (cada uma termina com ponto e vírgula)."""
    consulta = ""
    for linha in texto.splitlines(keepends=True):
        consulta += linha
        if sqlite3.complete_statement(consulta):
            yield consulta.strip()
            consulta = ""


def mostrar_tabela(colunas, linhas):
    """Imprime o resultado com as colunas alinhadas."""
    tabela = [colunas]
    for linha in linhas:
        tabela.append(["NULL" if valor is None else str(valor) for valor in linha])
    larguras = [max(len(linha[i]) for linha in tabela) for i in range(len(colunas))]

    for numero, linha in enumerate(tabela):
        print(" | ".join(valor.ljust(largura) for valor, largura in zip(linha, larguras)))
        if numero == 0:
            print("-+-".join("-" * largura for largura in larguras))
    print(f"({len(linhas)} linhas)")


def main():
    arquivos = sys.argv[1:] or TEMAS
    banco = criar_banco()

    for nome in arquivos:
        caminho = PASTA / nome
        if not caminho.is_file():
            sys.exit(f"Arquivo não encontrado: {nome}")
        print(f"\n########## {nome} ##########")
        for consulta in separar_consultas(caminho.read_text(encoding="utf-8")):
            cursor = banco.execute(consulta)
            colunas = [coluna[0] for coluna in cursor.description]
            print(f"\n{consulta}\n")
            mostrar_tabela(colunas, cursor.fetchall())

    banco.close()


if __name__ == "__main__":
    main()
