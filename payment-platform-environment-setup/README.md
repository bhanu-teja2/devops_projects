# Kubernetes-Based Payment Platform Environment Setup

This project demonstrates a reusable environment setup approach for payment-platform deployments using Docker, Kubernetes, Helm, Jenkins, FluxCD, and AWS-compatible operational patterns.

## What It Covers

- Namespace structure for application, monitoring, and operations workloads
- Kubernetes manifests for API, worker, config, secret, service, ingress, and health probes
- Environment-specific configuration through Kustomize overlays
- Helm chart structure for teams that package services as charts
- Runtime controls: RBAC, HPA, PDB, NetworkPolicy, ExternalSecrets, metrics, and alerts
- FluxCD GitOps rollout flow
- Jenkins pipeline template for build, scan, deploy, and validation
- Validation scripts for cluster readiness and post-deployment checks
- Operational runbooks for rollout, rollback, incident checks, and environment handover

## Layout

```text
payment-platform-environment-setup/
├── ci/Jenkinsfile
├── config/dev/application.yaml
├── flux/payment-platform-kustomization.yaml
├── helm/payment-api/
├── k8s/base/
├── k8s/overlays/{dev,sit,uat,prod}/
├── docs/
├── runbooks/
└── scripts/
```

## Deployment Flow

1. Create the required namespaces and labels.
2. Apply or reconcile the base platform dependencies.
3. Build and scan container images from CI.
4. Promote image tags through Git changes.
5. Let FluxCD reconcile the environment overlay.
6. Run validation scripts and publish readiness evidence.

## Experience-Level Highlights

- Multi-environment promotion with Kustomize overlays
- Least-privilege service account and RBAC model
- ExternalSecrets pattern for AWS Secrets Manager
- NetworkPolicy boundaries for ingress, monitoring, DNS, database, and HTTPS egress
- HPA and PDB for availability and controlled scaling
- Prometheus-compatible scrape and alert examples
- Helm chart example for chart-based deployment teams
- Runbooks for deployment, rollback, incident triage, and handover

## Quick Validation

```bash
./scripts/validate_environment.sh dev payment-platform-dev
./scripts/post_deploy_checks.sh payment-platform-dev payment-api
kubectl kustomize k8s/overlays/prod
```

## Adapting This Project

Replace the sample images, hostnames, and config values with real environment values. Keep secrets in a secret manager or sealed secret workflow instead of committing raw credentials.
