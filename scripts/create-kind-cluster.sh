#!/usr/bin/env bash
set -euo pipefail

# create-kind-cluster.sh
# Creates a local Kind cluster for cloud-native-lab.
# Usage: CLUSTER_NAME=my-cluster bash create-kind-cluster.sh

CLUSTER_NAME="${CLUSTER_NAME:-cloud-native-lab}"
KIND_CONFIG="${KIND_CONFIG:-kubernetes-labs/clusters/kind/kind-config.yaml}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "==> Creating Kind cluster '${CLUSTER_NAME}'..."

if ! command -v kind >/dev/null 2>&1; then
  echo "ERROR: kind is not installed."
  echo "  Install from: https://kind.sigs.k8s.io/docs/user/quick-start/"
  exit 1
fi

if ! command -v kubectl >/dev/null 2>&1; then
  echo "ERROR: kubectl is not installed."
  echo "  Install from: https://kubernetes.io/docs/tasks/tools/"
  exit 1
fi

if kind get clusters 2>/dev/null | grep -q "^${CLUSTER_NAME}$"; then
  echo "  Cluster '${CLUSTER_NAME}' already exists."
  echo "  Use 'kind delete cluster --name ${CLUSTER_NAME}' to delete it first."
  exit 0
fi

CONFIG_FILE="${REPO_ROOT}/${KIND_CONFIG}"
if [ -f "${CONFIG_FILE}" ]; then
  echo "  Using config: ${CONFIG_FILE}"
  kind create cluster --name "${CLUSTER_NAME}" --config "${CONFIG_FILE}"
else
  echo "  Config file not found: ${CONFIG_FILE}"
  echo "  Creating cluster with default settings..."
  kind create cluster --name "${CLUSTER_NAME}"
fi

echo ""
echo "==> Cluster '${CLUSTER_NAME}' created successfully."
echo ""
echo "  kubectl cluster-info --context kind-${CLUSTER_NAME}"
echo "  kubectl get nodes"
