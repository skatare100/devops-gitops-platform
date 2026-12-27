# DevOps GitOps Platform

A complete, portfolio-ready DevOps project by **Sourav Katare**: a FastAPI service shipped with Docker, deployed to Kubernetes with Helm, synced by Argo CD (GitOps), observed with Prometheus metrics, and provisioned locally with Terraform + kind. CI runs tests, linting, image build, and Helm/Terraform validation on every push.

> Building systems that don't wake me up at 3 a.m.

## Architecture
```
GitHub push -> GitHub Actions (test, lint, build, scan) -> GHCR image
     |                                                        |
     +-> Helm chart in Git -> Argo CD sync -> Kubernetes (kind / EKS-ready)
                                                   |
                                     FastAPI app + /metrics -> Prometheus -> Grafana
Terraform -> kind cluster (local) / cloud-ready module layout
```

## Quick start (local)
```bash
make test          # run unit tests
make run           # run API locally on :8000
make cluster       # Terraform: create kind cluster
make deploy        # Helm: install into Kubernetes
make argocd        # apply Argo CD Application (GitOps)
curl localhost:8000/healthz
curl localhost:8000/metrics
```

## What's inside
- `app/` FastAPI service with health, readiness, version and Prometheus metrics (route-template labels, no cardinality blow-up)
- `helm/devops-platform/` production-style chart: probes, resources, security context, HPA, NetworkPolicy, ServiceMonitor
- `terraform/` kind cluster provisioning, pinned providers, outputs with next steps
- `k8s/argocd/` Argo CD Application for GitOps sync with prune + self-heal
- `.github/workflows/ci.yml` tests, ruff, Docker build, Helm lint/template, Terraform fmt/validate
- `docs/` architecture, runbook (3 a.m. edition), and interview talking points

## Skills demonstrated
CI/CD, Kubernetes, Helm, Argo CD/GitOps, Terraform, Docker, Prometheus observability, security contexts, autoscaling, and operational runbooks.
