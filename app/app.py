import os

import pymysql
from flask import Flask, render_template, request, redirect, url_for

app = Flask(__name__)

DB_HOST = os.environ["DB_HOST"]
DB_USER = os.environ["DB_USER"]
DB_PASSWORD = os.environ["DB_PASSWORD"]
DB_NAME = os.environ.get("DB_NAME", "nombresdb")

_base_lista = False


def conectar(con_base=True):
    return pymysql.connect(
        host=DB_HOST,
        user=DB_USER,
        password=DB_PASSWORD,
        database=DB_NAME if con_base else None,
        connect_timeout=5,
        autocommit=True,
        charset="utf8mb4",
    )


def preparar_base():
    # Crea la base y la tabla la primera vez que se usa la app
    global _base_lista
    if _base_lista:
        return
    con = conectar(con_base=False)
    try:
        with con.cursor() as cur:
            cur.execute(f"CREATE DATABASE IF NOT EXISTS {DB_NAME} CHARACTER SET utf8mb4")
            cur.execute(f"USE {DB_NAME}")
            cur.execute(
                "CREATE TABLE IF NOT EXISTS nombres ("
                "id INT AUTO_INCREMENT PRIMARY KEY, "
                "nombre VARCHAR(100) NOT NULL, "
                "creado DATETIME DEFAULT CURRENT_TIMESTAMP)"
            )
        _base_lista = True
    finally:
        con.close()


@app.route("/", methods=["GET", "POST"])
def index():
    mensaje = None
    error = None
    try:
        preparar_base()
        con = conectar()
        try:
            with con.cursor() as cur:
                if request.method == "POST":
                    nombre = request.form.get("nombre", "").strip()
                    if nombre:
                        # Consulta parametrizada: evita inyeccion SQL
                        cur.execute("INSERT INTO nombres (nombre) VALUES (%s)", (nombre[:100],))
                        return redirect(url_for("index", ok=1))
                    error = "Escribi un nombre antes de guardar."
                cur.execute("SELECT nombre, creado FROM nombres ORDER BY id DESC LIMIT 10")
                registros = cur.fetchall()
        finally:
            con.close()
    except Exception as exc:
        registros = []
        error = f"No se pudo conectar con la base de datos: {exc}"

    if request.args.get("ok"):
        mensaje = "Nombre guardado correctamente."
    return render_template("index.html", registros=registros, mensaje=mensaje, error=error)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)