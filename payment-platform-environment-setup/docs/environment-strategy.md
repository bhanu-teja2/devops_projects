# Environment Strategy

## Environment Matrix

| Environment | Namespace | Replicas | HPA Range | Log Level | Purpose |
| --- | --- | ---: | --- | --- | --- |
| dev | `payment-platform-dev` | 1 | 1-3 | info | Developer validation |
| sit | `payment-platform-sit` | 2 | 2-4 | debug | Service integration testing |
| uat | `payment-platform-uat` | 2 | 2-6 | info | User acceptance testing |
| prod | `payment-platform-prod` | 3 | 3-10 | warn | Production-like deployment |

## Promotion Rules

1. Build once and promote immutable image tags.
2. Render manifests before every environment promotion.
3. Apply stricter checks as the image moves from dev to prod.
4. Keep secrets out of Git and reference them through ExternalSecrets.
5. Store validation output as deployment evidence.

## Operational Evidence

For each rollout, collect:

- rendered manifests
- image tag and source commit
- rollout status
- HPA state
- recent events
- pod readiness
- smoke-test result
