# Runbook — 3 a.m. edition

1. `kubectl -n devops-platform get pods` — check restarts/readiness.
2. `kubectl -n devops-platform logs deploy/devops-platform --tail=200`
3. Check `/healthz`, `/readyz`, `/metrics`; alert on 5xx rate and p95 latency.
4. Bad deploy? `argocd app rollback devops-platform` or revert the Git commit — Argo CD self-heals to Git.
5. Scale: HPA handles CPU; check `kubectl -n devops-platform get hpa`.
