# Architecture

Git is the source of truth. CI validates code, chart and Terraform; Argo CD reconciles the cluster to Git (prune + self-heal). Metrics use route templates to keep Prometheus cardinality bounded. Pods run non-root, read-only root filesystem, dropped capabilities, RuntimeDefault seccomp.
