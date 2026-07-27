#!/usr/bin/env bash
set -euo pipefail

# check-prerequisites.sh
# Checks that required tools are installed for cloud-native-lab.
# Core tools: Docker, kubectl, Kind
# Optional tools: Helm, Kustomize, Go

PASS="  ✔"
FAIL="  ✘"
WARN="  ⚠"

CORE_FAILURES=0

print_header() {
  echo ""
  echo "==============================="
  echo "  Cloud Native Lab"
  echo "  Prerequisite Check"
  echo "==============================="
  echo ""
}

check_tool() {
  local name="$1"
  local cmd="$2"
  local version_cmd="$3"
  local required="$4"

  if command -v "${cmd}" >/dev/null 2>&1; then
    local version
    version=$(eval "${version_cmd}" 2>/dev/null || echo "unknown")
    echo "${PASS} ${name}: ${version}"
  else
    if [ "${required}" = "true" ]; then
      echo "${FAIL} ${name}: NOT FOUND (required)"
      CORE_FAILURES=$((CORE_FAILURES + 1))
    else
      echo "${WARN} ${name}: NOT FOUND (optional)"
    fi
  fi
}

print_header

echo "Core tools (required):"
check_tool "Docker"    "docker"    "docker --version | head -1"            "true"
check_tool "kubectl"   "kubectl"   "kubectl version --client --short 2>/dev/null | head -1" "true"
check_tool "Kind"      "kind"      "kind --version"                        "true"
check_tool "Git"       "git"       "git --version"                         "true"
check_tool "Bash"      "bash"      "bash --version | head -1"              "true"

echo ""
echo "Optional tools (required for specific labs):"
check_tool "Helm"      "helm"      "helm version --short"                  "false"
check_tool "Kustomize" "kustomize" "kustomize version --short"             "false"
check_tool "Go"        "go"        "go version"                            "false"

echo ""

if [ "${CORE_FAILURES}" -gt 0 ]; then
  echo "==============================="
  echo "${FAIL} ${CORE_FAILURES} core tool(s) missing."
  echo "  Please install missing tools before running labs."
  echo "==============================="
  exit 1
else
  echo "==============================="
  echo "${PASS} All core tools are available."
  echo "==============================="
fi
