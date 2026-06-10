#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COLLECTION="$SCRIPT_DIR/../postman/reqres-collection.json"
ENVIRONMENT="$SCRIPT_DIR/../postman/reqres-environment.json"
REPORT_DIR="$SCRIPT_DIR/../docs/reports"

mkdir -p "$REPORT_DIR"

newman run "$COLLECTION" \
  --environment "$ENVIRONMENT" \
  --reporters htmlextra,cli \
  --reporter-htmlextra-export "$REPORT_DIR/test-report.html" \
  --reporter-htmlextra-title "Reqres API Test Report"

echo "Report saved to: $REPORT_DIR/test-report.html"
