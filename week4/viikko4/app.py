from flask import Flask, render_template
import pymysql

app = Flask(__name__)

def read_counter():
    conn = pymysql.connect(unix_socket="/run/mysqld/mysqld.sock",
                           user="ubuntu", database="viikko2")
    try:
        with conn.cursor() as cur:
            cur.execute("SELECT count FROM counter WHERE id = 1")
            return cur.fetchone()[0]
    finally:
        conn.close()

@app.route("/")
def index():
    return render_template("index.html", visits=read_counter())
