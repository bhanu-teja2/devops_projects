# DevOps Portfolio Upgrade Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Upgrade the DevOps portfolio repository so both projects demonstrate realistic 3-year DevOps engineering experience.

**Architecture:** Keep the repository as two portfolio projects, but deepen each project with production-style patterns. The payment platform project will model multi-environment Kubernetes/GitOps delivery, security, observability, and CI/CD promotion. The automation toolkit will model reusable operational automation, Terraform module structure, policy checks, and evidence generation.

**Tech Stack:** Kubernetes, Kustomize, Helm, FluxCD, Jenkins, Docker Compose, Terraform, Bash, Python, Prometheus-style monitoring, ExternalSecrets-style secret management, AWS-style infrastructure examples.

---

### Task 1: Payment Platform Environment Maturity

**Files:**
- Modify: `payment-platform-environment-setup/README.md`
- Create: `payment-platform-environment-setup/k8s/base/serviceaccount-rbac.yaml`
- Create: `payment-platform-environment-setup/k8s/base/hpa.yaml`
- Create: `payment-platform-environment-setup/k8s/base/pdb.yaml`
- Create: `payment-platform-environment-setup/k8s/base/networkpolicy.yaml`
- Create: `payment-platform-environment-setup/k8s/base/externalsecret.yaml`
- Create: `payment-platform-environment-setup/k8s/base/servicemonitor.yaml`
- Create: `payment-platform-environment-setup/k8s/base/prometheus-rule.yaml`
- Modify: `payment-platform-environment-setup/k8s/base/kustomization.yaml`
- Create: `payment-platform-environment-setup/k8s/overlays/sit/kustomization.yaml`
- Create: `payment-platform-environment-setup/k8s/overlays/uat/kustomization.yaml`
- Create: `payment-platform-environment-setup/k8s/overlays/prod/kustomization.yaml`
- Create: `payment-platform-environment-setup/docs/architecture.md`
- Create: `payment-platform-environment-setup/docs/environment-strategy.md`

- [ ] Add realistic Kubernetes platform controls: RBAC, HPA, PDB, NetworkPolicy, ExternalSecret example, ServiceMonitor, and alert rules.
- [ ] Add SIT/UAT/PROD overlays with environment-specific replicas and image tags.
- [ ] Update README and docs to explain architecture, promotion, and operations clearly.
- [ ] Verify with `kubectl kustomize` for all overlays.

### Task 2: CI/CD And GitOps Upgrade

**Files:**
- Modify: `payment-platform-environment-setup/ci/Jenkinsfile`
- Modify: `payment-platform-environment-setup/flux/payment-platform-kustomization.yaml`
- Create: `payment-platform-environment-setup/ci/promote-image-tag.sh`
- Create: `payment-platform-environment-setup/runbooks/rollback-runbook.md`
- Create: `payment-platform-environment-setup/runbooks/incident-triage-runbook.md`

- [ ] Expand Jenkins pipeline with lint, unit test placeholder, image scan placeholder, manifest render, deploy, rollback notes, and GitOps promotion.
- [ ] Expand Flux examples for multiple environments.
- [ ] Add operational runbooks for rollback and incident triage.
- [ ] Run shell syntax validation.

### Task 3: Automation Toolkit Maturity

**Files:**
- Modify: `devops-automation-toolkit/README.md`
- Create: `devops-automation-toolkit/Makefile`
- Create: `devops-automation-toolkit/scripts/evidence_bundle.sh`
- Create: `devops-automation-toolkit/scripts/policy_check.py`
- Create: `devops-automation-toolkit/scripts/render_kustomize_matrix.sh`
- Create: `devops-automation-toolkit/config/environments.yaml`
- Create: `devops-automation-toolkit/docs/interview-walkthrough.md`
- Create: `devops-automation-toolkit/docs/toolkit-architecture.md`

- [ ] Add a Makefile and scripts for repeatable validation, policy checking, Kustomize matrix rendering, and evidence bundle creation.
- [ ] Add environment inventory config and architecture docs.
- [ ] Run shell and Python validation.

### Task 4: Terraform Structure Upgrade

**Files:**
- Modify: `devops-automation-toolkit/terraform/main.tf`
- Modify: `devops-automation-toolkit/terraform/variables.tf`
- Create: `devops-automation-toolkit/terraform/outputs.tf`
- Create: `devops-automation-toolkit/terraform/modules/ecr/main.tf`
- Create: `devops-automation-toolkit/terraform/modules/ecr/variables.tf`
- Create: `devops-automation-toolkit/terraform/modules/iam_deployer/main.tf`
- Create: `devops-automation-toolkit/terraform/modules/iam_deployer/variables.tf`
- Create: `devops-automation-toolkit/terraform/environments/dev.tfvars.example`
- Create: `devops-automation-toolkit/terraform/environments/prod.tfvars.example`

- [ ] Convert Terraform from flat examples into module-based infrastructure examples.
- [ ] Add environment tfvars examples.
- [ ] Run `terraform fmt -check -recursive`.

### Task 5: Repository-Level Polish And Push

**Files:**
- Modify: `README.md`
- Create: `docs/interview-explanation.md`
- Create: `docs/demo-script.md`

- [ ] Add a professional root README summary.
- [ ] Add interview explanation and demo script docs.
- [ ] Run all local validation commands.
- [ ] Commit and push to GitHub.
