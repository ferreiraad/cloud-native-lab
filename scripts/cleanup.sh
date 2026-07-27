#!/usr/bin/env bash
set -euo pipefail

# cleanup.sh
# Removes temporary local files and optionally deletes the Kind cluster.
#
# This script ONLY deletes:
# - Temporary log files
# - Go build coverage files
# - The Kind cluster created by this repository (when CLEANUP_CLUSTER=true)
#
# It does NOT delete any Kubernetes namespaces or lab resources.
# Use the cleanup.sh script in each lab directory to clean up lab resources.

CLUSTER_NAME="${CLUSTER_NAME:-cloud-native-lab}"
CLEANUP_CLUSTER="${CLEANUP_CLUSTER:-false}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "==> Cleaning up local temporary files..."

find "${REPO_ROOT}" -name '*.log' -not -path '*/.git/*' -delete 2>/dev/null || true
find "${REPO_ROOT}" -name 'coverage.txt' -not -path '*/.git/*' -delete 2>/dev/null || true
find "${REPO_ROOT}" -name 'coverage.html' -not -path '*/.git/*' -delete 2>/dev/null || true

echo "    Temporary files removed."

if [ "${CLEANUP_CLUSTER}" = "true" ]; then
  echo ""
  echo "==> Deleting Kind cluster '${CLUSTER_NAME}'..."
  CLUSTER_NAME="${CLUSTER_NAME}" bash "${SCRIPT_DIR}/delete-kind-cluster.sh"
else
  echo ""
  echo "  Skipping cluster deletion."
  echo "  To also delete the Kind cluster, run:"
  echo "    CLEANUP_CLUSTER=true bash scripts/cleanup.sh"
  echo "  or:"
  echo "    make cluster-delete"
fi

echo ""
echo "==> Cleanup complete."
