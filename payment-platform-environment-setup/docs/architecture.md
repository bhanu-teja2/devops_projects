# Payment Platform Environment Architecture

## Purpose

This project models how a DevOps engineer can standardize Kubernetes environments for payment-platform services across development, testing, user acceptance, and production-like stages.

## Core Architecture

```text
Developer Commit
    |
    v
Jenkins Pipeline
    |
    |-- build container image
    |-- run static checks
    |-- scan image and manifests
    |-- update GitOps image tag
    v
Git Repository
    |
    v
FluxCD Reconciliation
    |
    v
Kubernetes Environment
```

## Kubernetes Controls

- `Deployment` defines runtime configuration, probes, security context, and resources.
- `Service` exposes HTTP and metrics ports inside the cluster.
- `HorizontalPodAutoscaler` scales the API based on CPU and memory pressure.
- `PodDisruptionBudget` protects availability during voluntary disruptions.
- `NetworkPolicy` limits ingress and egress paths.
- `ServiceAccount`, `Role`, and `RoleBinding` model least-privilege runtime access.
- `ExternalSecret` models secret retrieval from AWS Secrets Manager.
- `ServiceMonitor` and `PrometheusRule` model observability and alerting.

## Environment Promotion

The project uses Kustomize overlays for:

- `dev`: low replica count, debug-friendly defaults
- `sit`: integration testing defaults
- `uat`: business validation defaults
- `prod`: higher availability and stricter runtime defaults

Each overlay can promote an image tag independently while preserving a shared base manifest.

## Why This Matters

Payment systems need predictable deployments, traceable configuration, fast rollback, and clear operational evidence. This structure demonstrates those practices without exposing proprietary implementation details.
