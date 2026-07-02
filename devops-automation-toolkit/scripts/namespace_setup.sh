#!/usr/bin/env bash
set -euo pipefail

namespace="${1:-}"
environment="${2:-dev}"

if [[ -z "$namespace" ]]; then
  echo "usage: $0 <namespace> [environment]" >&2
  exit 2
fi

kubectl create namespace "$namespace" --dry-run=client -o yaml | kubectl apply -f -
kubectl label namespace "$namespace" "environment=${environment}" --overwrite
kubectl label namespace "$namespace" "managed-by=devops-automation-toolkit" --overwrite

echo "Namespace ${namespace} is ready"
