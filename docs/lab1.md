# Lab 1 — Justification du Dockerfile

1. **Ordre et cache** : `requirements.txt` est copié et installé (`pip install --no-cache-dir`) avant le code ; après une modification de `app/main.py`, le rebuild affiche `pip install` en `CACHED` et ne refait que la copie du code.
2. **Taille** : `python:3.12-slim` et un `.dockerignore` (`.git`, `.venv`, `output/`, `tests/`, caches, secrets) font passer l'image de 2,18 Go (`kraken-bootstrap:naif`, `python:3.12` + `COPY . .`) à 584 Mo, soit −73 %.
3. **Sécurité et configuration** : le job tourne avec l'utilisateur `app` (`id -u` → 1000, pas root), propriétaire de `/app/output` ; `OUTPUT_DIR` a une valeur par défaut (`ENV`) et se surcharge avec `-e OUTPUT_DIR=/out -v "$(pwd)/out:/out"` pour récupérer le Parquet sur l'hôte, sans modifier le code.
