# Stage 1: Builder

FROM python:3.12-slim AS builder
WORKDIR /app
COPY requirements.txt .
EXPOSE 8000
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Stage 2: Production final image

FROM python:3.12-slim
WORKDIR /app

RUN useradd -m appuser

COPY --from=builder /install /usr/local
COPY main.py .
USER appuser
EXPOSE 8000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
