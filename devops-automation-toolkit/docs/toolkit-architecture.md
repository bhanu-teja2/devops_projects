# Automation Toolkit Architecture

## Purpose

The toolkit groups repeatable DevOps checks into scripts and make targets so environment validation is consistent across teams and releases.

## Components

- `cluster_check.sh`: cluster access, nodes, system pod, and storage class checks
- `namespace_setup.sh`: namespace creation and standard labels
- `deployment_validation.sh`: rollout and deployment condition checks
- `log_collection.sh`: pod logs and event collection
- `migration_execution.sh`: Kubernetes Job wrapper for SQL migrations
- `readiness_report.py`: JSON report for handover evidence
- `render_kustomize_matrix.sh`: renders all environment overlays
- `policy_check.py`: lightweight static policy checks against rendered manifests
- `evidence_bundle.sh`: gathers deployment evidence for incident or release records

## Operating Model

1. Render manifests.
2. Run policy checks.
3. Deploy or reconcile via GitOps.
4. Validate rollout.
5. Generate readiness and evidence reports.
6. Attach evidence to the release or incident record.
