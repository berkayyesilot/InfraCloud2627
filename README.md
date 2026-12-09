# Flask deployment (venv en Docker)

Flask-app `sample_app` op poort 5050.

## Docker
    sudo docker build -t sample-app-image .
    sudo docker run -d --name sample-app -p 5050:5050 sample-app-image

## venv
    python3 -m venv venv && . venv/bin/activate
    pip install -r requirements.txt
    python sample_app.py

Extern bereikbaar via Static PAT op router-1: poort 50505 naar 5050.
Base-image: python:3.9-slim-bullseye (de nieuwere images werkten niet op de oudere Docker in LABVM).
