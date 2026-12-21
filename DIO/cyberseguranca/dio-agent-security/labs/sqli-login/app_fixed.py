"""Laboratório didático: login CORRIGIDO com consulta parametrizada."""
import sqlite3


def init_db(path=":memory:"):
    conn = sqlite3.connect(path)
    conn.execute("CREATE TABLE users (username TEXT, password TEXT)")
    conn.execute("INSERT INTO users VALUES ('admin', 'senha-ficticia-123')")
    return conn


def login(conn, username, password):
    # Os "?" mantêm o dado separado do comando SQL
    query = "SELECT * FROM users WHERE username = ? AND password = ?"
    return conn.execute(query, (username, password)).fetchone() is not None


if __name__ == "__main__":
    conn = init_db()
    user = input("Usuário: ")
    pwd = input("Senha: ")
    print("Login OK" if login(conn, user, pwd) else "Login negado")
