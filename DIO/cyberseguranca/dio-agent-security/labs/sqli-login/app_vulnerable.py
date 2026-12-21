"""Laboratório didático: login VULNERÁVEL a SQL Injection.

Código próprio, só para estudo local. Nunca use em produção.
"""
import sqlite3


def init_db(path=":memory:"):
    conn = sqlite3.connect(path)
    conn.execute("CREATE TABLE users (username TEXT, password TEXT)")
    conn.execute("INSERT INTO users VALUES ('admin', 'senha-ficticia-123')")
    return conn


def login(conn, username, password):
    # FALHA: a entrada da pessoa é concatenada direto no SQL
    query = (
        "SELECT * FROM users WHERE username = '" + username
        + "' AND password = '" + password + "'"
    )
    return conn.execute(query).fetchone() is not None


if __name__ == "__main__":
    conn = init_db()
    user = input("Usuário: ")
    pwd = input("Senha: ")
    print("Login OK" if login(conn, user, pwd) else "Login negado")
