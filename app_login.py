from flask import Flask, request, render_template_string, redirect, url_for
import sqlite3

app = Flask(__name__)

def init_db():
    with sqlite3.connect("users.db") as conn:
        conn.execute("CREATE TABLE IF NOT EXISTS users (username TEXT PRIMARY KEY, password TEXT)")

HTML = """
<!DOCTYPE html>
<html>
<head><title>Flask App Login</title></head>
<body>
    <h2>{{ mode }} op App 2</h2>
    {% if msg %}<p><strong>{{ msg }}</strong></p>{% endif %}
    <form method="post">
        <input type="text" name="username" placeholder="Gebruikersnaam" required><br><br>
        <input type="password" name="password" placeholder="Wachtwoord" required><br><br>
        <button type="submit">{{ mode }}</button>
    </form>
    <p><a href="{{ link_url }}">{{ link_text }}</a></p>
</body>
</html>
"""

@app.route("/", methods=["GET", "POST"])
def login():
    msg = ""
    if request.method == "POST":
        u, p = request.form["username"], request.form["password"]
        with sqlite3.connect("users.db") as conn:
            row = conn.execute("SELECT * FROM users WHERE username=? AND password=?", (u, p)).fetchone()
        msg = f"Welkom {u}, je bent ingelogd!" if row else "Ongeldige gegevens."
    return render_template_string(HTML, mode="Inloggen", msg=msg, link_url="/signup", link_text="Nog geen account? Registreer hier (Signup)")

@app.route("/signup", methods=["GET", "POST"])
def signup():
    msg = ""
    if request.method == "POST":
        u, p = request.form["username"], request.form["password"]
        try:
            with sqlite3.connect("users.db") as conn:
                conn.execute("INSERT INTO users VALUES (?, ?)", (u, p))
            return redirect(url_for("login"))
        except sqlite3.IntegrityError:
            msg = "Gebruikersnaam bestaat al."
    return render_template_string(HTML, mode="Registreren (Signup)", msg=msg, link_url="/", link_text="Terug naar Inloggen")

if __name__ == "__main__":
    init_db()
    app.run(host="0.0.0.0", port=5051)
