# Rollback Runbook

## When To Use

Use this when a deployment causes failed readiness checks, elevated error rate, failed smoke tests, or business validation issues.

## GitOps Rollback

1. Identify the last known good image tag.

   ```bash
   git log -- payment-platform-environment-setup/k8s/overlays/prod/kustomization.yaml
   ```

2. Revert the image tag change.

   ```bash
   git revert <commit-sha>
   git push
   ```

3. Trigger or wait for FluxCD reconciliation.

   ```bash
   flux reconcile kustomization payment-platform-prod -n flux-system
   ```

4. Validate rollout.

   ```bash
   ./payment-platform-environment-setup/scripts/post_deploy_checks.sh payment-platform-prod payment-api
   ```

## Manual Emergency Rollback

Use only when GitOps reconciliation is unavailable.

```bash
kubectl -n payment-platform-prod rollout undo deployment/payment-api
kubectl -n payment-platform-prod rollout status deployment/payment-api --timeout=180s
```

## Evidence To Capture

- failed image tag
- rollback image tag
- rollout status
- application logs
- Kubernetes events
- alert timestamps
