import pandas as pd
import psycopg2
from psycopg2.extras import execute_values

# ============================================================
# CONFIGURAÇÕES — ajuste se necessário
# ============================================================
EXCEL_PATH = "Biblioteca_livros_campos_preenchidos.xlsx"

DB_CONFIG = {
    "host":     "localhost",
    "database": "biblioteca",
    "user":     "postgres",
    "password": "biblioteca",   # troque pela sua senha se for diferente
    "port":     5432
}
# ============================================================

def to_none(val):
    """Converte NaN, NaT e strings vazias para None (NULL no banco)."""
    if val is None:
        return None
    try:
        if pd.isna(val):
            return None
    except (TypeError, ValueError):
        pass
    return val

def importar():
    # 1. Lê o Excel
    print("📂 Lendo o arquivo Excel...")
    df = pd.read_excel(EXCEL_PATH, dtype={"isbn": str})

    print(f"   {len(df)} livros encontrados.")
    print(f"   Colunas: {list(df.columns)}\n")

    # 2. Conecta no banco
    print("🔌 Conectando ao PostgreSQL...")
    conn = psycopg2.connect(**DB_CONFIG)
    cur = conn.cursor()

    # 3. Backup antes de apagar
    print("💾 Criando backup da tabela atual (livros_backup)...")
    cur.execute("DROP TABLE IF EXISTS livros_backup;")
    cur.execute("CREATE TABLE livros_backup AS SELECT * FROM livros;")
    print("   Backup criado com sucesso.\n")

    # 4. Apaga registros antigos e reinicia o ID
    print("🗑️  Removendo registros antigos...")
    cur.execute("TRUNCATE TABLE livros RESTART IDENTITY;")

    # 5. Prepara e insere os novos registros
    print("📥 Inserindo novos registros...")
    rows = []
    for _, row in df.iterrows():
        rows.append((
            to_none(row["titulo"]),
            to_none(row["autor"]),
            to_none(row["isbn"]),
            to_none(row["editora"]),
            int(row["ano_publicacao"]) if to_none(row["ano_publicacao"]) is not None else None,
            int(row["num_paginas"])    if to_none(row["num_paginas"])    is not None else None,
            None,  # data_emprestimo — todas vazias no Excel
            None,  # data_devolucao  — todas vazias no Excel
            to_none(row["disponivel"]) or "S",
        ))

    execute_values(cur, """
        INSERT INTO livros
            (titulo, autor, isbn, editora, ano_publicacao, num_paginas,
             data_emprestimo, data_devolucao, disponivel)
        VALUES %s
    """, rows)

    conn.commit()
    cur.close()
    conn.close()

    print(f"\n✅ Pronto! {len(rows)} livros importados com sucesso.")
    print("   Acesse http://localhost:5000 para conferir.")

if __name__ == "__main__":
    importar()
