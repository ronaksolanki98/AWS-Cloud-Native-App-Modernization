#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE="${ROOT_DIR}/configs/application.properties.tpl"
OUTPUT_DIR="${ROOT_DIR}/configs/generated"
OUTPUT_FILE="${OUTPUT_DIR}/application.properties"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  set -a
  # shellcheck disable=SC1091
  source "${ROOT_DIR}/.env"
  set +a
fi

required_vars=(
  DB_HOST
  DB_PORT
  DB_NAME
  DB_USER
  DB_PASSWORD
  MEMCACHED_HOST
  MEMCACHED_PORT
  RABBITMQ_HOST
  RABBITMQ_PORT
  RABBITMQ_USER
  RABBITMQ_PASSWORD
)

for var_name in "${required_vars[@]}"; do
  if [[ -z "${!var_name:-}" ]]; then
    echo "Missing required variable: ${var_name}" >&2
    exit 1
  fi
done

mkdir -p "${OUTPUT_DIR}"

template_content="$(cat "${TEMPLATE}")"
for var_name in "${required_vars[@]}"; do
  template_content="${template_content//\$\{${var_name}\}/${!var_name}}"
done

printf '%s\n' "${template_content}" > "${OUTPUT_FILE}"
echo "Generated ${OUTPUT_FILE}"
