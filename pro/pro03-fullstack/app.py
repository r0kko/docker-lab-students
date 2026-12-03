import os
from contextlib import closing

from flask import Flask, render_template_string
import psycopg2
import redis

app = Flask(__name__)
cache = redis.Redis(host="cache")


@app.route("/")
def index():
    with closing(psycopg2.connect(
        host="db",
        database="mydb",
        user="postgres",
        password=os.environ["POSTGRES_PASSWORD"],
    )) as connection:
        with connection.cursor() as cursor:
            cursor.execute("SELECT name FROM users ORDER BY id;")
            users = cursor.fetchall()
    visits = cache.incr("visits")
    return render_template_string(
        "<h1>Users</h1><ul>{% for user in users %}<li>{{ user[0] }}</li>{% endfor %}</ul>"
        "<p>Visits: {{ visits }}</p>",
        users=users,
        visits=visits,
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5001)
