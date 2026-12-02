# Lab 2 — CI

- La CI (lint ruff + pytest) tourne sur chaque push et PR ; l'image est poussée sur GHCR taguée par SHA uniquement depuis `main`.
- Le ruleset `main-protegee` exige une PR et les checks `kraken / lint-test` et `kraken / build-push` : la PR « test-casse » est restée bloquée tant que le test échouait.
- La logique CI vit dans le workflow réutilisable `Rxyan1/kraken` ; ce dépôt n'a plus qu'un appelant de quelques lignes.
