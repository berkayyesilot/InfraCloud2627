#!/bin/bash
# Dit script automatiseert de deployment van beide Flask apps in een Linux omgeving.

echo "=== Start Automated Deployment ==="

# 1. Update en installeer benodigdheden
echo "[1/5] Installeren van benodigde software..."
sudo apt update -y
sudo apt install -y python3 python3-pip python3-venv

# 2. Setup App 1 (Sample App)
echo "[2/5] Opzetten van App 1 (venv)..."
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
deactivate

# 3. Setup App 2 (Login App)
echo "[3/5] Opzetten van App 2 (venv2)..."
python3 -m venv venv2
source venv2/bin/activate
pip install flask
deactivate

# 4. Start de apps op de achtergrond
echo "[4/5] Starten van de applicaties..."
# Start App 1 op poort 5050
nohup ./venv/bin/python3 sample_app.py > app1.log 2>&1 &
# Start App 2 op poort 5051
nohup ./venv2/bin/python3 app_login.py > app2.log 2>&1 &

echo "[5/5] Deployment voltooid!"
echo "App 1 draait op: http://localhost:5050 (Log: app1.log)"
echo "App 2 draait op: http://localhost:5051 (Log: app2.log)"
echo "======================================"
