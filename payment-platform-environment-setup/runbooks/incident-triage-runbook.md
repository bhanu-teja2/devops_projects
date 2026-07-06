# Incident Triage Runbook

## First 10 Minutes

1. Confirm service impact.

   ```bash
   kubectl -n payment-platform-prod get deploy,po,svc,ingress
   ```

2. Check rollout and pod state.

   ```bash
   kubectl -n payment-platform-prod rollout status deployment/payment-api
   kubectl -n payment-platform-prod describe deployment/payment-api
   ```

3. Check recent events.

   ```bash
   kubectl -n payment-platform-prod get events --sort-by=.lastTimestamp
   ```

4. Collect logs.

   ```bash
   kubectl -n payment-platform-prod logs deployment/payment-api --all-containers=true --tail=300
   ```

## Common Failure Areas

- bad image tag or pull secret
- failed readiness probe
- missing ExternalSecret sync
- blocked NetworkPolicy egress
- database or downstream timeout
- insufficient CPU or memory limits

## Escalation Data

Attach:

- namespace
- image tag
- pod names
- rollout status
- failing probe output
- recent events
- last deployment commit
