# Demo Script

## 5-Minute Demo

1. Show repository structure.

   ```bash
   tree -L 3
   ```

2. Explain the payment-platform setup.

   ```bash
   ls payment-platform-environment-setup
   ```

3. Render dev and prod manifests.

   ```bash
   kubectl kustomize payment-platform-environment-setup/k8s/overlays/dev
   kubectl kustomize payment-platform-environment-setup/k8s/overlays/prod
   ```

4. Run toolkit validation.

   ```bash
   make -C devops-automation-toolkit validate
   ```

5. Show Terraform module structure.

   ```bash
   find devops-automation-toolkit/terraform -maxdepth 3 -type f | sort
   terraform -chdir=devops-automation-toolkit/terraform fmt -check -recursive
   ```

## What To Say

This repository shows how I would standardize a Kubernetes-based payment-platform deployment. It includes environment overlays, runtime controls, GitOps delivery, Jenkins CI/CD, operational automation, Terraform modules, and runbooks. The goal is repeatability, validation, and clear operational handover.
