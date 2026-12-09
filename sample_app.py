from flask import Flask, request, render_template
from datetime import datetime

app = sample = Flask(__name__)

@sample.route("/")
def main():
    nu = datetime.now().strftime("%d-%m-%Y %H:%M:%S")
    return render_template("index.html", ip=request.remote_addr, tijd=nu)

if __name__ == "__main__":
    sample.run(host="0.0.0.0", port=5050)
