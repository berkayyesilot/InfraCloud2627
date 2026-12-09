#!/bin/bash
echo "--- Start Preparation Script ---"
sudo apt update
sudo apt install -y python3 python3-pip python3-venv git

cd /opt/flask-app
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
pip install gunicorn
deactivate

python3 -m venv venv2
source venv2/bin/activate
pip install flask gunicorn
deactivate

sudo tee /etc/systemd/system/flask_app.service > /dev/null << 'SERVICE'
[Unit]
Description=Flask App 1
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/opt/flask-app
Environment="PATH=/opt/flask-app/venv/bin"
ExecStart=/opt/flask-app/venv/bin/gunicorn -w 2 -b 0.0.0.0:5050 sample_app:app
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

sudo tee /etc/systemd/system/flask_app_login.service > /dev/null << 'SERVICE'
[Unit]
Description=Flask App 2 Login
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/opt/flask-app
Environment="PATH=/opt/flask-app/venv2/bin"
ExecStart=/opt/flask-app/venv2/bin/gunicorn -w 2 -b 0.0.0.0:5051 app_login:app
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable flask_app flask_app_login
sudo systemctl restart flask_app flask_app_login
echo "--- Deployment Voltooid! ---"
