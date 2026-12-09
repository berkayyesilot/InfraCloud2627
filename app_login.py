from flask import Flask, render_template_string, request

app = Flask(__name__)

HTML = '''
<!DOCTYPE html>
<html>
<head><title>Flask App Login</title></head>
<body>
    <h2>Inloggen op App 2</h2>
    <form method="POST">
        <input type="text" name="username" placeholder="Gebruikersnaam" required><br><br>
        <input type="password" name="password" placeholder="Wachtwoord" required><br><br>
        <button type="submit">Login</button>
    </form>
</body>
</html>
'''

@app.route("/", methods=["GET", "POST"])
def index():
    if request.method == "POST":
        user = request.form.get("username")
        return f"<h1>Welkom {user}!</h1><p>Je bent succesvol ingelogd op App 2.</p>"
    return render_template_string(HTML)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5051)
