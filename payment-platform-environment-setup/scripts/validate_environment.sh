#!/usr/bin/env bash
set -euo pipefail

environment="${1:-}"
namespace="${2:-}"

if [[ -z "$environment" || -z "$namespace" ]]; then
  echo "usage: $0 <environment> <namespace>" >&2
  exit 2
fi

echo "Validating environment: ${environment}"
kubectl get namespace "$namespace" >/dev/null
kubectl get nodes
kubectl -n "$namespace" get configmap payment-api-config >/dev/null
kubectl -n "$namespace" get service payment-api >/dev/null
kubectl -n "$namespace" get deployment payment-api >/dev/null
kubectl -n "$namespace" rollout status deployment/payment-api --timeout=120s

echo "Environment ${environment} is ready"
