#!/usr/bin/env bash
set -euo pipefail

echo "[1/3] Checking shell script syntax..."
for f in scripts/*.sh; do bash -n "$f"; done
echo "  [OK] Shell syntax valid."

echo "[2/3] Checking Terraform syntax (Method 1)..."
if command -v terraform > /dev/null 2>&1; then
  terraform -chdir=terraform/method1-local-kind validate > /dev/null && echo "  [OK] Method 1 Terraform valid."
else
  echo "  [SKIP] terraform CLI not installed."
fi

echo "[3/3] Checking Helm chart (if populated)..."
if [[ -s helm/mern-stack/Chart.yaml ]] && command -v helm > /dev/null 2>&1; then
  helm lint helm/mern-stack
else
  echo "  [SKIP] helm lint skipped (populate in Generation 4)."
fi
