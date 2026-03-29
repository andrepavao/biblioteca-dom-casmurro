# Biblioteca Municipal Dom Casmurro
Sistema de gerenciamento de empréstimos de livros.

## Requisitos
- Python 3.11+
- PostgreSQL 16+

## Instalação

1. Instale as dependências:
   pip install -r requirements.txt

2. Crie o banco de dados no PostgreSQL:
   - Crie um banco chamado: biblioteca
   - Execute o arquivo: schema.sql no pgAdmin

3. Configure a senha do banco em db.py:
   password="biblioteca"

4. Inicie o servidor:
   python app.py

5. Acesse no navegador:
   http://localhost:5000