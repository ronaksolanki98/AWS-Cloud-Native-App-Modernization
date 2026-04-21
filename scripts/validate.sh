#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_paths=(
  "${ROOT_DIR}/README.md"
  "${ROOT_DIR}/docs/architecture.md"
  "${ROOT_DIR}/docs/setup.md"
  "${ROOT_DIR}/docker/Dockerfile"
  "${ROOT_DIR}/kubernetes/overlays/production/kustomization.yaml"
  "${ROOT_DIR}/infrastructure/terraform/environments/production/main.tf"
  "${ROOT_DIR}/.github/workflows/ci-cd.yml"
)

for path in "${required_paths[@]}"; do
  [[ -f "${path}" ]] || { echo "Missing required file: ${path}" >&2; exit 1; }
done

if command -v shellcheck >/dev/null 2>&1; then
  shellcheck "${ROOT_DIR}"/scripts/*.sh
else
  echo "shellcheck not found; skipping shell script lint"
fi

if command -v terraform >/dev/null 2>&1; then
  terraform -chdir="${ROOT_DIR}/infrastructure/terraform/environments/production" fmt -check -recursive
else
  echo "terraform not found; skipping Terraform fmt check"
fi

if command -v kubectl >/dev/null 2>&1; then
  kubectl kustomize "${ROOT_DIR}/kubernetes/overlays/production" >/dev/null
else
  echo "kubectl not found; skipping Kubernetes render check"
fi

echo "Validation completed successfully"
