FROM python:3.9-slim-bullseye
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --progress-bar off -r requirements.txt
COPY . .
EXPOSE 5050
CMD ["python", "sample_app.py"]



