FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt* pyproject.toml* ./
RUN pip install --no-cache-dir --upgrade pip && pip install --no-cache-dir -r requirements.txt

COPY . .

# Roda sem root
RUN useradd --create-home --uid 10001 app
USER app

ENV PORT=8080
EXPOSE 8080

CMD ["python", "main.py"]
