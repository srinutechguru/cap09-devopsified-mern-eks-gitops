#!/usr/bin/env bash
set -euo pipefail

VALUES_FILE="${1:-helm/mern-stack/values-dev.yaml}"
NEW_TAG="${2:-}"

if [[ -z "${NEW_TAG}" ]]; then
  echo "Usage: ./scripts/promote.sh <values-file> <new-tag>"
  exit 1
fi

sed -i.bak -E "s|(tag:\s*\")[^\"]+(\")|\1${NEW_TAG}\2|g" "${VALUES_FILE}"
rm -f "${VALUES_FILE}.bak"
echo "[OK] Updated image tags in ${VALUES_FILE} -> ${NEW_TAG}"
