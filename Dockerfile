FROM python:3.11-slim

WORKDIR /app

COPY app/ /app/
COPY training/model.pkl /app/model.pkl
COPY requirements-api.txt .

RUN pip install --no-cache-dir -r requirements-api.txt

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
