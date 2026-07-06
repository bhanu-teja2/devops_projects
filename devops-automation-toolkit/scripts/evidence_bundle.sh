#!/usr/bin/env bash
set -euo pipefail

namespace="${1:-}"
output_dir="${2:-artifacts/evidence}"

if [[ -z "$namespace" ]]; then
  echo "usage: $0 <namespace> [output-dir]" >&2
  exit 2
fi

mkdir -p "$output_dir"

kubectl -n "$namespace" get deploy,po,svc,hpa,pdb,networkpolicy -o wide >"${output_dir}/workloads.txt"
kubectl -n "$namespace" get events --sort-by=.lastTimestamp >"${output_dir}/events.txt"
kubectl -n "$namespace" describe deployment payment-api >"${output_dir}/payment-api-deployment.txt"
kubectl -n "$namespace" logs deployment/payment-api --all-containers=true --tail=300 >"${output_dir}/payment-api.log" || true

cat >"${output_dir}/summary.txt" <<SUMMARY
Namespace: ${namespace}
Generated: $(date -u +"%Y-%m-%dT%H:%M:%SZ")
Files:
- workloads.txt
- events.txt
- payment-api-deployment.txt
- payment-api.log
SUMMARY

echo "Evidence bundle written to ${output_dir}"
