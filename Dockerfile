# Image du job kraken-bootstrap : stations de vélos -> taux de remplissage -> Parquet.
FROM python:3.12-slim

# Pas de .pyc ni de sortie bufferisée ; dossier de sortie par défaut, surchargeable avec -e.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    OUTPUT_DIR=/app/output

WORKDIR /app

# Utilisateur non-root (uid 1000), créé avant de copier quoi que ce soit.
RUN useradd --create-home --uid 1000 app

# Dépendances d'abord : cette couche reste en cache tant que requirements.txt ne change pas.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Le code ensuite (change souvent) ; le dossier de sortie appartient à l'utilisateur d'exécution.
COPY --chown=app:app app/ app/
COPY --chown=app:app data/ data/
RUN mkdir -p "$OUTPUT_DIR" && chown app:app "$OUTPUT_DIR"

USER app
CMD ["python", "-m", "app.main"]
