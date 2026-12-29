FROM python:3.12-slim-bookworm
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && playwright install --with-deps chromium
COPY comcigan_app.py .
CMD gunicorn -w 1 --threads 4 --timeout 180 -b 0.0.0.0:${PORT:-10000} comcigan_app:app
