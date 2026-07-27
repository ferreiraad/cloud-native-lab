#!/usr/bin/env bash
set -euo pipefail

# validate-manifests.sh
# Validates Kubernetes YAML manifests found in kubernetes-labs/ and certifications/.
#
# Validation strategy:
# 1. If kubeconform is installed, use it for schema validation.
# 2. If kubectl is available and a cluster is reachable, use server-side dry-run.
# 3. If only kubectl is available, use client-side dry-run.
#
# Limitations:
# - Client-side dry-run does not validate against a real API server.
# - CRDs and custom resources cannot be validated without a running cluster.
# - Excluded: .github/workflows/ (GitHub Actions YAML, not Kubernetes manifests).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

SEARCH_DIRS=(
  "kubernetes-labs"
  "certifications"
)

KUBERNETES_VERSION="${KUBERNETES_VERSION:-1.30.0}"
ERRORS=0

echo "==> Validating Kubernetes manifests..."
echo "    Search directories: ${SEARCH_DIRS[*]}"
echo ""

# Collect YAML files
mapfile -t YAML_FILES < <(
  find "${SEARCH_DIRS[@]/#/${REPO_ROOT}/}" \
    -name '*.yaml' -o -name '*.yml' 2>/dev/null \
    | grep -v '.github' \
    | sort
)

if [ "${#YAML_FILES[@]}" -eq 0 ]; then
  echo "  No YAML files found."
  exit 0
fi

echo "  Found ${#YAML_FILES[@]} YAML file(s)."
echo ""

if command -v kubeconform >/dev/null 2>&1; then
  echo "--- Using kubeconform (Kubernetes ${KUBERNETES_VERSION})..."
  if ! kubeconform \
    -kubernetes-version "${KUBERNETES_VERSION}" \
    -strict \
    -summary \
    -ignore-missing-schemas \
    "${YAML_FILES[@]}"; then
    ERRORS=$((ERRORS + 1))
  fi
elif command -v kubectl >/dev/null 2>&1; then
  echo "--- kubeconform not found. Using kubectl dry-run..."
  CLUSTER_AVAILABLE=false
  if kubectl cluster-info >/dev/null 2>&1; then
    CLUSTER_AVAILABLE=true
    echo "    Cluster is reachable. Using server-side dry-run."
  else
    echo "    No cluster reachable. Using client-side dry-run."
    echo "    NOTE: Client-side validation is limited."
  fi

  for file in "${YAML_FILES[@]}"; do
    relative="${file#${REPO_ROOT}/}"
    if [ "${CLUSTER_AVAILABLE}" = "true" ]; then
      if ! kubectl apply -f "${file}" --dry-run=server 2>&1; then
        echo "  FAILED: ${relative}"
        ERRORS=$((ERRORS + 1))
      else
        echo "  OK: ${relative}"
      fi
    else
      if ! kubectl apply -f "${file}" --dry-run=client 2>&1; then
        echo "  FAILED: ${relative}"
        ERRORS=$((ERRORS + 1))
      else
        echo "  OK: ${relative}"
      fi
    fi
  done
else
  echo "  WARNING: Neither kubeconform nor kubectl found."
  echo "  Install kubeconform: https://github.com/yannh/kubeconform"
  echo "  Install kubectl: https://kubernetes.io/docs/tasks/tools/"
  exit 0
fi

echo ""
if [ "${ERRORS}" -gt 0 ]; then
  echo "==> Validation FAILED with ${ERRORS} error(s)."
  exit 1
else
  echo "==> Validation passed."
fi
