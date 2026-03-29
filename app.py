from flask import Flask, render_template, jsonify
from db import get_connection
from datetime import date, timedelta

app = Flask(__name__)

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/livros")
def listar_livros():
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute("""
        SELECT id, titulo, autor, isbn, editora,
               ano_publicacao, num_paginas,
               disponivel,
               TO_CHAR(data_devolucao, 'DD/MM/YYYY') AS data_devolucao
        FROM livros
        ORDER BY titulo
    """)
    colunas = [col[0] for col in cursor.description]
    livros = [dict(zip(colunas, row)) for row in cursor.fetchall()]
    cursor.close()
    conn.close()
    return jsonify(livros)

@app.route("/reservar/<int:livro_id>", methods=["POST"])
def reservar(livro_id):
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute(
        "SELECT disponivel FROM livros WHERE id = %s",
        (livro_id,)
    )
    row = cursor.fetchone()

    if not row or row[0] == 'N':
        cursor.close()
        conn.close()
        return jsonify({"erro": "Livro indisponível para empréstimo."}), 400

    hoje = date.today()
    devolucao = hoje + timedelta(days=15)

    cursor.execute("""
        UPDATE livros
        SET data_emprestimo = %s,
            data_devolucao  = %s,
            disponivel      = 'N'
        WHERE id = %s
    """, (hoje, devolucao, livro_id))

    conn.commit()
    cursor.close()
    conn.close()

    return jsonify({
        "mensagem": "Reserva realizada com sucesso!",
        "data_emprestimo": hoje.strftime("%d/%m/%Y"),
        "data_devolucao":  devolucao.strftime("%d/%m/%Y")
    })

if __name__ == "__main__":
    app.run(debug=True)