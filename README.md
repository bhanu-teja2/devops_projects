# DevOps Projects

Portfolio repository containing reusable DevOps examples for payment-platform style environments. The repo is intentionally public-safe, but it demonstrates patterns expected from a DevOps engineer with hands-on Kubernetes, CI/CD, GitOps, Terraform, scripting, and operations experience.

## Projects

### Kubernetes-Based Payment Platform Environment Setup

Reusable Kubernetes environment setup approach for payment-platform deployments. It covers namespace structure, application manifests, config management, Helm packaging, FluxCD rollout flow, Jenkins CI/CD, validation steps, observability, security controls, and operational runbooks.

Path: [payment-platform-environment-setup](./payment-platform-environment-setup)

### DevOps Automation Toolkit

Reusable scripts and templates for cluster checks, deployment validation, policy checks, log collection, namespace setup, migration execution, rendered-manifest validation, evidence bundling, and readiness reporting. It also includes modular Terraform examples, Docker Compose local environments, Kubernetes manifests, Jenkins templates, and operational runbooks.

Path: [devops-automation-toolkit](./devops-automation-toolkit)

## Repository Layout

```text
.
├── payment-platform-environment-setup/
│   ├── ci/
│   ├── config/
│   ├── flux/
│   ├── k8s/
│   ├── runbooks/
│   └── scripts/
└── devops-automation-toolkit/
    ├── ci/
    ├── docker-compose/
    ├── k8s/
    ├── runbooks/
    ├── scripts/
    └── terraform/
```

## Prerequisites

- Docker
- kubectl
- kustomize or `kubectl kustomize`
- Jenkins or another CI runner
- Terraform for provisioning examples
- AWS CLI when adapting the infrastructure examples to AWS

## Demo Commands

```bash
kubectl kustomize payment-platform-environment-setup/k8s/overlays/dev
kubectl kustomize payment-platform-environment-setup/k8s/overlays/prod
make -C devops-automation-toolkit validate
terraform -chdir=devops-automation-toolkit/terraform fmt -check -recursive
```

## Interview Positioning

Use this repo to explain how you standardize:

- Kubernetes environment setup across dev, SIT, UAT, and prod-like stages
- CI/CD flow from build to image promotion
- GitOps reconciliation with FluxCD
- operational checks, evidence collection, rollback, and incident triage
- Terraform module structure for repeatable cloud resources

## Notes

The examples are intentionally generic and sanitized. Replace sample image names, domains, secrets, account IDs, and environment values before using them in a real deployment.
