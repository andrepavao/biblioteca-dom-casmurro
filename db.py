import psycopg2

def get_connection():
    conn = psycopg2.connect(
        host="localhost",
        port=5432,
        database="biblioteca",
        user="postgres",
        password="biblioteca"
    )
    return conn