# Payment Platform Deployment Runbook

## Purpose

Use this runbook to deploy or validate a Kubernetes-based payment-platform environment.

## Prerequisites

- kubeconfig points to the target cluster
- FluxCD is installed when using GitOps reconciliation
- Image tag is built and available in the target registry
- Secrets are created through the approved secret management process

## Deployment Steps

1. Validate cluster access.

   ```bash
   kubectl cluster-info
   kubectl get nodes
   ```

2. Render Kubernetes manifests.

   ```bash
   kubectl kustomize payment-platform-environment-setup/k8s/overlays/dev
   ```

3. Apply manifests manually or let FluxCD reconcile the overlay.

   ```bash
   kubectl apply -k payment-platform-environment-setup/k8s/overlays/dev
   ```

4. Confirm rollout.

   ```bash
   ./payment-platform-environment-setup/scripts/post_deploy_checks.sh payment-platform-dev payment-api
   ```

## Rollback

1. Revert the image tag or manifest change in Git.
2. Trigger Flux reconciliation or apply the previous overlay.
3. Confirm the deployment is healthy.

## Handover Checklist

- Namespace exists and has expected labels
- Deployment rollout is complete
- Service and ingress are reachable
- ConfigMap and Secret references are present
- Logs contain no startup errors
- Readiness and liveness probes are passing
