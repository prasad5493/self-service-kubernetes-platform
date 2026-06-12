#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="${1:-}"
ENVIRONMENT="${2:-}"
HOSTNAME="${3:-}"

if [[ -z "$SERVICE_NAME" || -z "$ENVIRONMENT" || -z "$HOSTNAME" ]]; then
  echo "Usage: ./scripts/render-service.sh <service-name> <environment> <hostname>"
  echo "Example: ./scripts/render-service.sh payment-api dev payment.dev.example.com"
  exit 1
fi

case "$ENVIRONMENT" in
  dev|stage|prod) ;;
  *) echo "Environment must be one of: dev, stage, prod"; exit 1 ;;
esac

TARGET_DIR="examples/${SERVICE_NAME}"

if [[ -d "$TARGET_DIR" ]]; then
  echo "Target already exists: $TARGET_DIR"
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp -R templates/service-onboarding/* "$TARGET_DIR/"

find "$TARGET_DIR" -type f -name "*.yaml" -print0 | while IFS= read -r -d '' file; do
  sed -i.bak \
    -e "s/SERVICE_NAME/${SERVICE_NAME}/g" \
    -e "s/ENVIRONMENT/${ENVIRONMENT}/g" \
    -e "s/HOSTNAME/${HOSTNAME}/g" \
    "$file"
  rm -f "${file}.bak"
done

echo "Generated service onboarding files in $TARGET_DIR"
echo "Render with: kubectl kustomize $TARGET_DIR/overlays/$ENVIRONMENT"
