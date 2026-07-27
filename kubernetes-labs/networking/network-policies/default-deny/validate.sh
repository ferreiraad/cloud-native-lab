#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-netpol"

echo "==> Validating default-deny NetworkPolicy lab..."

echo "--- Checking Pods are running..."
kubectl wait pod client-pod   --namespace="${NAMESPACE}"   --for=condition=Ready   --timeout=60s

kubectl rollout status deployment/backend   --namespace="${NAMESPACE}"   --timeout=60s

echo "--- Checking NetworkPolicies..."
kubectl get networkpolicy --namespace="${NAMESPACE}"

NP_COUNT=$(kubectl get networkpolicy --namespace="${NAMESPACE}" --no-headers | wc -l)
if [ "${NP_COUNT}" -lt 1 ]; then
  echo "WARNING: No NetworkPolicies found in namespace."
fi

echo ""
echo "==> Validation complete."
echo ""
echo "NOTE: Actual NetworkPolicy enforcement depends on the CNI."
echo "  Kind with kindnet does NOT enforce NetworkPolicy."
echo "  Use Calico or Cilium to test enforcement."
echo ""
echo "Manual test (connectivity before policies):"
echo "  kubectl exec client-pod -n ${NAMESPACE} -- wget -qO- http://backend-svc --timeout=3"
