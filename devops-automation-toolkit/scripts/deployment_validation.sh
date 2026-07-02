#!/usr/bin/env bash
set -euo pipefail

namespace="${1:-}"
deployment="${2:-}"

if [[ -z "$namespace" || -z "$deployment" ]]; then
  echo "usage: $0 <namespace> <deployment>" >&2
  exit 2
fi

kubectl -n "$namespace" get deployment "$deployment" >/dev/null
kubectl -n "$namespace" rollout status "deployment/${deployment}" --timeout=180s
kubectl -n "$namespace" get pods -l "app.kubernetes.io/name=${deployment}" -o wide
kubectl -n "$namespace" describe deployment "$deployment" | sed -n '/Conditions:/,$p'
