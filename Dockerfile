# ms_notificaciones (FastAPI + Gmail API).
# credentials/ (credentials.json and token.pickle) is NOT copied: docker compose
# mounts it as a volume, because it is secret and the token is refreshed there.
FROM python:3.13-slim
WORKDIR /app
COPY requeriments.txt ./
RUN pip install --no-cache-dir -r requeriments.txt
COPY main.py JPASports.jpg ./
EXPOSE 8000
# main.py listens on 127.0.0.1 when run directly; in a container it must be 0.0.0.0.
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
