# DevOps Projects

Portfolio repository containing reusable DevOps examples for payment-platform style environments.

## Projects

### Kubernetes-Based Payment Platform Environment Setup

Reusable Kubernetes environment setup approach for payment-platform deployments. It covers namespace structure, application manifests, config management, FluxCD rollout flow, Jenkins CI/CD, validation steps, and operational runbooks.

Path: [payment-platform-environment-setup](./payment-platform-environment-setup)

### DevOps Automation Toolkit

Reusable scripts and templates for cluster checks, deployment validation, log collection, namespace setup, migration execution, and readiness reporting. It also includes Terraform-style provisioning examples, Docker Compose local environments, Kubernetes manifests, Jenkins templates, and operational runbooks.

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

## Notes

The examples are intentionally generic and sanitized. Replace sample image names, domains, secrets, account IDs, and environment values before using them in a real deployment.
