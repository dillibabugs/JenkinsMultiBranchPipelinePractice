
#!/bin/bash

set -e

APP_NAME=$1
ENVIRONMENT=$2
BRANCH=$3

echo "======================================"
echo "          DEPLOYMENT SIMULATION"
echo "======================================"

echo "Application : $APP_NAME"
echo "Environment : $ENVIRONMENT"
echo "Git Branch  : $BRANCH"

case "$ENVIRONMENT" in

    DEV)
        echo "Deploying to Development environment..."
        ;;

    QA)
        echo "Deploying to QA environment..."
        ;;

    INT)
        echo "Deploying to Integration environment..."
        ;;

    STAGE)
        echo "Deploying to Staging environment..."
        ;;

    PROD)
        echo "Deploying to Production environment..."
        ;;

    *)
        echo "Unknown environment"
        exit 1
        ;;
esac

echo "Deployment simulation completed."
echo "Environment: $ENVIRONMENT"
echo "Branch: $BRANCH"

