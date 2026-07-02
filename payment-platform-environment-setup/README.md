# Kubernetes-Based Payment Platform Environment Setup

This project demonstrates a reusable environment setup approach for payment-platform deployments using Docker, Kubernetes, Jenkins, FluxCD, and AWS-compatible operational patterns.

## What It Covers

- Namespace structure for application, monitoring, and operations workloads
- Kubernetes manifests for API, worker, config, secret, service, ingress, and health probes
- Environment-specific configuration through Kustomize overlays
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
├── k8s/base/
├── k8s/overlays/dev/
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

## Quick Validation

```bash
./scripts/validate_environment.sh dev payment-platform-dev
./scripts/post_deploy_checks.sh payment-platform-dev payment-api
```

## Adapting This Project

Replace the sample images, hostnames, and config values with real environment values. Keep secrets in a secret manager or sealed secret workflow instead of committing raw credentials.
