#!/bin/bash

set -e

URL="$1"

if [ -z "$URL" ]; then
  echo "Usage: ./smoke-test.sh URL"
  exit 1
fi

echo "Testing Drupal application..."

STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$STATUS" -eq 200 ]; then
  echo "SUCCESS: Application is responding."
else
  echo "FAILED: HTTP status $STATUS"
  exit 1
fi