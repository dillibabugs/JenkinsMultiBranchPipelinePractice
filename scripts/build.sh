
#!/bin/bash

set -e

APP_NAME=$1
APP_VERSION=$2
ENVIRONMENT=$3

echo "======================================"
echo "            BUILD PROCESS"
echo "======================================"

echo "Application : $APP_NAME"
echo "Version     : $APP_VERSION"
echo "Environment : $ENVIRONMENT"

echo "Preparing application build..."

mkdir -p build

cat > build/build-info.txt <<EOF
Application=$APP_NAME
Version=$APP_VERSION
Environment=$ENVIRONMENT
BuildDate=$(date)
EOF

echo "Build artifact generated successfully."

cat build/build-info.txt

echo "BUILD COMPLETED FOR $ENVIRONMENT"

