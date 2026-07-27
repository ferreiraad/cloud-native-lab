#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python3}"
DOCS_VENV="${DOCS_VENV:-${REPO_ROOT}/.venv-docs}"

if ! command -v "${PYTHON_BIN}" >/dev/null 2>&1; then
  echo "ERROR: ${PYTHON_BIN} was not found." >&2
  echo "Install Python 3 or set PYTHON_BIN to a compatible Python executable." >&2
  exit 1
fi

if [ ! -f "${REPO_ROOT}/mkdocs.yml" ]; then
  echo "ERROR: mkdocs.yml was not found at ${REPO_ROOT}." >&2
  exit 1
fi

if [ ! -x "${DOCS_VENV}/bin/python" ]; then
  echo "Creating documentation environment at ${DOCS_VENV}..."
  "${PYTHON_BIN}" -m venv "${DOCS_VENV}"
fi

DOCS_PYTHON="${DOCS_VENV}/bin/python"

if ! "${DOCS_PYTHON}" -c "import mkdocs, material" >/dev/null 2>&1; then
  echo "Installing pinned documentation dependencies..."
  "${DOCS_PYTHON}" -m pip install --requirement \
    "${REPO_ROOT}/requirements-docs.txt"
fi

cd "${REPO_ROOT}"

echo "Starting Cloud Native Lab documentation..."
echo "Local URL: http://127.0.0.1:8000/"

exec "${DOCS_PYTHON}" -m mkdocs serve "$@"
