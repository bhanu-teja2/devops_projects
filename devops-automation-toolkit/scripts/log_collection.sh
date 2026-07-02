#!/usr/bin/env bash
set -euo pipefail

namespace="${1:-}"
output_dir="${2:-./artifacts/logs}"

if [[ -z "$namespace" ]]; then
  echo "usage: $0 <namespace> [output-dir]" >&2
  exit 2
fi

mkdir -p "$output_dir"
kubectl -n "$namespace" get pods -o wide >"${output_dir}/pods.txt"
kubectl -n "$namespace" get events --sort-by=.lastTimestamp >"${output_dir}/events.txt"

while read -r pod; do
  kubectl -n "$namespace" logs "$pod" --all-containers=true --tail=500 >"${output_dir}/${pod}.log" || true
done < <(kubectl -n "$namespace" get pods -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}')

echo "Logs collected in ${output_dir}"
