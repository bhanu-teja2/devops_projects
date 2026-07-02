# DevOps Automation Toolkit Operations Runbook

## Cluster Readiness

```bash
./devops-automation-toolkit/scripts/cluster_check.sh
```

Confirm:

- API server is reachable
- Nodes are Ready
- Core system pods are Running
- Storage classes exist when workloads need persistent volumes

## Namespace Setup

```bash
./devops-automation-toolkit/scripts/namespace_setup.sh demo-payments dev
```

Confirm labels are present:

```bash
kubectl get namespace demo-payments --show-labels
```

## Deployment Validation

```bash
./devops-automation-toolkit/scripts/deployment_validation.sh demo-payments sample-api
```

Use this after each deployment or rollback to confirm rollout health and pod state.

## Log Collection

```bash
./devops-automation-toolkit/scripts/log_collection.sh demo-payments ./artifacts/logs
```

Attach the generated logs and event files to deployment or incident records.

## Migration Execution

```bash
./devops-automation-toolkit/scripts/migration_execution.sh demo-payments db-migration ./migrations/001_init.sql
```

Before running migrations:

- Confirm database secret exists in the target namespace
- Confirm SQL has been reviewed
- Confirm rollback or restore plan exists

## Readiness Report

```bash
python3 ./devops-automation-toolkit/scripts/readiness_report.py --namespace demo-payments --output readiness-report.json
```

Use the report as environment handover evidence after setup or release validation.
