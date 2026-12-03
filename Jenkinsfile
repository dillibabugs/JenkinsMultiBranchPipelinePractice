
pipeline {

    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        buildDiscarder(logRotator(
            numToKeepStr: '10',
            artifactNumToKeepStr: '5'
        ))
    }

    environment {
        APP_NAME = 'multibranch-demo-app'
        APP_VERSION = '1.0'

        BUILD_ENV = "${env.BRANCH_NAME == 'dev' ? 'DEV' : env.BRANCH_NAME == 'integration' ? 'INT' : env.BRANCH_NAME == 'qa' ? 'QA' : env.BRANCH_NAME == 'staging' ? 'STAGE' : env.BRANCH_NAME == 'main' ? 'PROD' : ''}"

        CONFIG_FILE = "${env.BRANCH_NAME == 'dev' ? 'config/dev.properties' : env.BRANCH_NAME == 'integration' ? 'config/integration.properties' : env.BRANCH_NAME == 'qa' ? 'config/qa.properties' : env.BRANCH_NAME == 'staging' ? 'config/staging.properties' : env.BRANCH_NAME == 'main' ? 'config/prod.properties' : ''}"
    }

    stages {

        stage('Initialize') {
            steps {
                script {

                    echo '======================================'
                    echo '       MULTIBRANCH PIPELINE'
                    echo '======================================'

                    echo "Application : ${env.APP_NAME}"
                    echo "Branch      : ${env.BRANCH_NAME}"
                    echo "Build Number: ${env.BUILD_NUMBER}"
                    echo "Environment : ${env.BUILD_ENV}"
                    echo "Config File : ${env.CONFIG_FILE}"

                    if (!env.BUILD_ENV?.trim() ||
                        !env.CONFIG_FILE?.trim()) {
                        error "Unsupported branch: ${env.BRANCH_NAME}"
                    }

                    echo 'Branch configuration successful'
                    echo '======================================'
                }
            }
        }

        stage('Checkout Validation') {
            steps {
                echo "Environment: ${env.BUILD_ENV}"
                echo "Branch: ${env.BRANCH_NAME}"

                sh '''
                    set -e

                    echo "Checking project files..."

                    test -f Jenkinsfile
                    test -f README.md
                    test -f src/application.txt
                    test -f "${CONFIG_FILE}"

                    test -f scripts/build.sh
                    test -f scripts/test.sh
                    test -f scripts/validate.sh
                    test -f scripts/deploy.sh

                    chmod +x scripts/*.sh

                    echo "Project structure validation successful"
                '''
            }
        }

        stage('Build') {
            steps {
                echo "Starting BUILD for ${env.BUILD_ENV}"

                sh '''
                    set -e

                    ./scripts/build.sh \
                        "${APP_NAME}" \
                        "${APP_VERSION}" \
                        "${BUILD_ENV}"
                '''

                archiveArtifacts artifacts: 'build/**',
                    fingerprint: true
            }
        }

        stage('Test') {
            steps {
                echo "Starting TEST for ${env.BUILD_ENV}"

                sh '''
                    set -e

                    ./scripts/test.sh \
                        "${APP_NAME}" \
                        "${BUILD_ENV}"
                '''
            }
        }

        stage('Environment Validation') {
            steps {
                echo "Validating ${env.BUILD_ENV} configuration"

                sh '''
                    set -e

                    ./scripts/validate.sh "${CONFIG_FILE}"
                '''
            }
        }

        stage('Deploy Simulation') {
            steps {
                script {

                    echo '======================================'
                    echo "DEPLOYMENT ENVIRONMENT: ${env.BUILD_ENV}"
                    echo "GIT BRANCH: ${env.BRANCH_NAME}"
                    echo '======================================'

                    if (env.BRANCH_NAME == 'main') {
                        echo 'Production deployment simulation'

                    } else if (env.BRANCH_NAME == 'staging') {
                        echo 'Staging deployment simulation'

                    } else {
                        echo "Non-production deployment simulation: ${env.BUILD_ENV}"
                    }
                }

                sh '''
                    set -e

                    ./scripts/deploy.sh \
                        "${APP_NAME}" \
                        "${BUILD_ENV}" \
                        "${BRANCH_NAME}"
                '''
            }
        }
    }

    post {

        success {
            echo '======================================'
            echo 'BUILD SUCCESSFUL'
            echo "Branch      : ${env.BRANCH_NAME}"
            echo "Environment : ${env.BUILD_ENV}"
            echo '======================================'
        }

        failure {
            echo '======================================'
            echo 'BUILD FAILED'
            echo "Branch      : ${env.BRANCH_NAME}"
            echo "Environment : ${env.BUILD_ENV}"
            echo '======================================'
        }

        always {
            echo 'Pipeline execution completed.'
            echo "Branch: ${env.BRANCH_NAME}"
            echo "Build: ${env.BUILD_NUMBER}"
        }
    }
}
