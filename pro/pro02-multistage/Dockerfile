FROM python:3.8-slim AS builder
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends build-essential libpq-dev \
    && rm -rf /var/lib/apt/lists/*
COPY pro/pro02-multistage/requirements.txt .
RUN python -m venv /opt/venv \
    && /opt/venv/bin/pip install --no-cache-dir --no-binary=psycopg2 -r requirements.txt
COPY lab2/task04-compose-files/app.py .
ENV PATH="/opt/venv/bin:${PATH}"
EXPOSE 5001
CMD ["python", "app.py"]

FROM python:3.8-slim AS runtime
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends libpq5 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=builder /opt/venv /opt/venv
COPY --from=builder /app/app.py .
ENV PATH="/opt/venv/bin:${PATH}"
EXPOSE 5001
CMD ["python", "app.py"]
