
#!/bin/bash

set -e

APP_NAME=$1
ENVIRONMENT=$2

echo "======================================"
echo "             TEST PROCESS"
echo "======================================"

echo "Application : $APP_NAME"
echo "Environment : $ENVIRONMENT"

echo "Running application validation..."

if [ -f "build/build-info.txt" ]; then
    echo "PASS: Build artifact exists"
else
    echo "FAIL: Build artifact missing"
    exit 1
fi

if grep -q "Environment=$ENVIRONMENT" build/build-info.txt; then
    echo "PASS: Environment information matches"
else
    echo "FAIL: Environment mismatch"
    exit 1
fi

echo "All tests passed for $ENVIRONMENT"

