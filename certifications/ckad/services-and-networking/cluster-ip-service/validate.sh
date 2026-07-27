#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-networking"
DEPLOYMENT="web-backend"
SERVICE="web-backend-svc"

echo "==> Validating cluster-ip-service lab..."

echo "--- Waiting for Deployment rollout..."
kubectl rollout status deployment/"${DEPLOYMENT}" \
  --namespace="${NAMESPACE}" \
  --timeout=120s

echo "--- Checking Service exists..."
kubectl get service "${SERVICE}" --namespace="${NAMESPACE}" > /dev/null

echo "--- Checking endpoints..."
ENDPOINTS=$(kubectl get endpoints "${SERVICE}" \
  --namespace="${NAMESPACE}" \
  -o jsonpath='{.subsets[*].addresses}')

if [ -z "${ENDPOINTS}" ]; then
  echo "ERROR: Service has no endpoints. Check that selector labels match Pod labels."
  exit 1
fi

echo ""
echo "==> Validation passed."
kubectl get deployment "${DEPLOYMENT}" --namespace="${NAMESPACE}"
kubectl get service "${SERVICE}" --namespace="${NAMESPACE}"
kubectl get endpoints "${SERVICE}" --namespace="${NAMESPACE}"
