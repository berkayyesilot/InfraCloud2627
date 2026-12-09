# Flask deployment (venv en Docker)
Dit project bevat twee Flask-applicaties:
1. **App 1**: Basis Flask app (`sample_app.py`), draait op poort 5050.
2. **App 2**: Flask app met login (`app_login.py`), draait op poort 5051.

## Deployment met Python VENV (Linux Server)
1. Zorg dat de code op de server staat in `/opt/flask-app`.
2. Voer het script `./prepare.sh` uit.
