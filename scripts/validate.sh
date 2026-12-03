
#!/bin/sh

set -eu

CONFIG_FILE="${1:-}"

echo "======================================"
echo "       CONFIGURATION VALIDATION"
echo "======================================"

if [ -z "$CONFIG_FILE" ]; then
    echo "ERROR: Configuration file not specified"
    exit 1
fi

if [ ! -f "$CONFIG_FILE" ]; then
    echo "ERROR: Configuration file not found: $CONFIG_FILE"
    exit 1
fi

echo "Validating: $CONFIG_FILE"

REQUIRED_KEYS="
environment
application.name
server.port
deployment.target
debug.enabled
replicas
"

for KEY in $REQUIRED_KEYS
do
    if grep -Fq "${KEY}=" "$CONFIG_FILE"; then
        echo "PASS: $KEY exists"
    else
        echo "FAIL: $KEY missing"
        exit 1
    fi
done

echo "======================================"
echo "Configuration validation successful"
echo "======================================"
