#!/usr/bin/env bash
set -euo pipefail

echo "Cluster:"
kubectl cluster-info

echo
echo "Nodes:"
kubectl get nodes -o wide

echo
echo "System pods not running:"
kubectl get pods -A --field-selector=status.phase!=Running

echo
echo "Storage classes:"
kubectl get storageclass
