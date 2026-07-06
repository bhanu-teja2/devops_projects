#!/usr/bin/env bash
set -euo pipefail

environment="${1:-}"
image_tag="${2:-}"

if [[ -z "$environment" || -z "$image_tag" ]]; then
  echo "usage: $0 <environment> <image-tag>" >&2
  exit 2
fi

overlay="payment-platform-environment-setup/k8s/overlays/${environment}/kustomization.yaml"

if [[ ! -f "$overlay" ]]; then
  echo "overlay not found: ${overlay}" >&2
  exit 1
fi

current_line="$(grep -n 'newTag:' "$overlay" | head -1 | cut -d: -f1)"
if [[ -z "$current_line" ]]; then
  echo "newTag entry not found in ${overlay}" >&2
  exit 1
fi

sed -i.bak "s/newTag: .*/newTag: ${image_tag}/" "$overlay"
rm -f "${overlay}.bak"

git diff -- "$overlay"
echo "Updated ${overlay} to image tag ${image_tag}"
