# Lab 3b — GitOps

1. Commit de déploiement dans `deployments` : `d96c74101d1a51c545b700709610437c2858865d` (`deploy kraken-bootstrap 1c049a4…`, auteur kraken-bot, sans PR).
2. Run Airflow `success` : `manual__2026-12-02T13:28:10.143720+00:00` (DAG `kraken-bootstrap`, lu depuis `deployments` via git-sync).
3. Commit de rollback dans `kraken-bootstrap` : `99b3f564df65d3f7d493c7875b18256ea856fbf2` (`git revert` du changement de schedule, fusionné par PR #7).
