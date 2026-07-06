#!/usr/bin/env bash
set -euo pipefail

overlay_root="${1:-}"
output_dir="${2:-artifacts/rendered}"

if [[ -z "$overlay_root" || ! -d "$overlay_root" ]]; then
  echo "usage: $0 <overlay-root> [output-dir]" >&2
  exit 2
fi

mkdir -p "$output_dir"

for overlay in "$overlay_root"/*; do
  [[ -d "$overlay" ]] || continue
  environment="$(basename "$overlay")"
  output_file="${output_dir}/${environment}.yaml"
  kubectl kustomize "$overlay" >"$output_file"
  echo "Rendered ${environment} -> ${output_file}"
done
