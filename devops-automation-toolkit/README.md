# DevOps Automation Toolkit

Reusable automation examples for cluster checks, deployment validation, log collection, namespace setup, migration execution, manifest policy checks, Kustomize matrix rendering, evidence bundling, and environment readiness reporting.

## Contents

- Shell scripts for Kubernetes operations
- Python readiness report generator
- Lightweight manifest policy checker
- Kustomize matrix renderer
- Evidence bundle generator for releases and incidents
- Terraform-style AWS infrastructure examples
- Docker Compose local development environment
- Kubernetes sample manifests
- Jenkins pipeline template
- Operational runbook

## Common Commands

```bash
./scripts/cluster_check.sh
./scripts/namespace_setup.sh demo-payments dev
./scripts/deployment_validation.sh demo-payments sample-api
./scripts/log_collection.sh demo-payments ./artifacts/logs
python3 scripts/readiness_report.py --namespace demo-payments --output readiness-report.json
make validate
```

## Safety Notes

- Scripts default to validation and evidence collection.
- Migration execution requires an explicit SQL file path.
- Terraform examples are templates and should be reviewed before use.
- Replace sample images, domains, and account values before running in production.

## Experience-Level Highlights

- Repeatable `make validate` workflow
- Rendered-manifest policy checks
- Environment inventory for approval and evidence-retention rules
- Evidence bundle generation for releases and incidents
- Modular Terraform example structure
- Interview walkthrough and architecture documentation
