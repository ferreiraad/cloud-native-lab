#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="ckad-deployment"
DEPLOYMENT="web-app"

echo "==> Validating rolling-update lab..."

echo "--- Waiting for rollout to complete..."
kubectl rollout status deployment/"${DEPLOYMENT}" \
  --namespace="${NAMESPACE}" \
  --timeout=120s

echo "--- Checking replica count..."
READY=$(kubectl get deployment "${DEPLOYMENT}" \
  --namespace="${NAMESPACE}" \
  -o jsonpath='{.status.readyReplicas}')

if [ "${READY}" -lt 3 ]; then
  echo "ERROR: Expected 3 ready replicas, found ${READY}"
  exit 1
fi

echo ""
echo "==> Validation passed."
kubectl get deployment "${DEPLOYMENT}" --namespace="${NAMESPACE}"
kubectl get pods -l app="${DEPLOYMENT}" --namespace="${NAMESPACE}"
