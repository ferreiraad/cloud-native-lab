#!/usr/bin/env bash
set -euo pipefail

# delete-kind-cluster.sh
# Deletes the local Kind cluster for cloud-native-lab.
# Usage: CLUSTER_NAME=my-cluster bash delete-kind-cluster.sh

CLUSTER_NAME="${CLUSTER_NAME:-cloud-native-lab}"

echo "==> Deleting Kind cluster '${CLUSTER_NAME}'..."

if ! command -v kind >/dev/null 2>&1; then
  echo "ERROR: kind is not installed."
  exit 1
fi

if ! kind get clusters 2>/dev/null | grep -q "^${CLUSTER_NAME}$"; then
  echo "  Cluster '${CLUSTER_NAME}' does not exist. Nothing to delete."
  exit 0
fi

kind delete cluster --name "${CLUSTER_NAME}"

echo ""
echo "==> Cluster '${CLUSTER_NAME}' deleted."
