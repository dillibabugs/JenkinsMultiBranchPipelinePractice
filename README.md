
# Jenkins Multibranch Pipeline Practice

## 1. Project Overview

Project Name: Jenkins Multibranch Pipeline Practice

Level: Intermediate

CI/CD Tool: Jenkins

Pipeline Type: Declarative Pipeline

Source Control: Git

Purpose:
To understand Jenkins Multibranch Pipeline by creating
five Git branches, each representing a different
deployment environment.

The pipeline automatically identifies the branch
and selects the corresponding environment configuration.

---

## 2. Project Objectives

This project helps us understand:

1. Jenkins Multibranch Pipeline.
2. Automatic branch discovery.
3. Branch-based pipeline execution.
4. Jenkins environment variables.
5. Declarative Pipeline syntax.
6. Groovy scripting inside Jenkinsfile.
7. Shell script execution from Jenkins.
8. Environment-specific configurations.
9. Pipeline stages and post conditions.
10. Build, test, validation and deployment simulation.

---

## 3. Git Branches and Environment Mapping

| Git Branch | Environment | Config File |
|------------|-------------|-------------|
| development | DEV | dev.properties |
| qa | QA | qa.properties |
| integration | INT | integration.properties |
| staging | STAGE | staging.properties |
| main | PROD | prod.properties |

Each branch contains the same project structure.

The Jenkinsfile determines the environment based on
the current Git branch.

---

## 4. Project Structure

jenkins-multibranch-practice/

    Jenkinsfile
    README.md

    config/
        dev.properties
        qa.properties
        integration.properties
        staging.properties
        prod.properties

    scripts/
        build.sh
        test.sh
        validate.sh
        deploy.sh

    src/
        application.txt

    .gitignore

---

## 5. Pipeline Execution Flow

When Jenkins detects a branch, it executes:

1. Initialize
2. Checkout Validation
3. Build
4. Test
5. Environment Validation
6. Deploy Simulation
7. Post Build Actions

---

## 6. Branch Identification

Jenkins provides a built-in environment variable:

BRANCH_NAME

This variable identifies the branch currently being
executed by the Multibranch Pipeline.

Example:

If the branch is development:

BRANCH_NAME = development

The Jenkinsfile maps this branch to:

BUILD_ENV = DEV

If the branch is staging:

BRANCH_NAME = staging

The Jenkinsfile maps this branch to:

BUILD_ENV = STAGE

---

## 7. Important Jenkins Environment Variables

| Variable | Description |
|----------|-------------|
| BRANCH_NAME | Current Git branch |
| BUILD_NUMBER | Current build number |
| BUILD_ID | Jenkins build identifier |
| JOB_NAME | Jenkins job name |
| WORKSPACE | Current workspace |
| BUILD_URL | Jenkins build URL |

---

## 8. Pipeline Stage Explanation

### Initialize

Identifies the current branch.

Maps the branch to the correct environment.

Loads the environment-specific configuration path.

### Checkout Validation

Checks whether the required project files exist.

### Build

Runs build.sh.

Creates a build artifact containing application
and environment information.

### Test

Runs test.sh.

Validates the generated build artifact.

### Environment Validation

Runs validate.sh.

Checks whether all required configuration keys exist.

### Deploy Simulation

Runs deploy.sh.

Displays the environment-specific deployment message.

No actual infrastructure deployment takes place.

### Post

Displays the final build status.

Reports the current branch and environment.

---

## 9. Expected Output

### Development Branch

Branch: development
Environment: DEV

BUILD PROCESS
Application: multibranch-demo-app
Environment: DEV

TEST PROCESS
All tests passed for DEV

DEPLOYMENT SIMULATION
Deploying to Development environment...

BUILD SUCCESSFUL
Branch: development
Environment: DEV

---

### QA Branch

Branch: qa
Environment: QA

BUILD PROCESS
Application: multibranch-demo-app
Environment: QA

TEST PROCESS
All tests passed for QA

DEPLOYMENT SIMULATION
Deploying to QA environment...

BUILD SUCCESSFUL
Branch: qa
Environment: QA

---

### Integration Branch

Branch: integration
Environment: INT

BUILD PROCESS
Environment: INT

TEST PROCESS
All tests passed for INT

DEPLOYMENT SIMULATION
Deploying to Integration environment...

BUILD SUCCESSFUL
Branch: integration
Environment: INT

---

### Staging Branch

Branch: staging
Environment: STAGE

BUILD PROCESS
Environment: STAGE

TEST PROCESS
All tests passed for STAGE

DEPLOYMENT SIMULATION
Deploying to Staging environment...

BUILD SUCCESSFUL
Branch: staging
Environment: STAGE

---

### Production Branch

Branch: main
Environment: PROD

BUILD PROCESS
Environment: PROD

TEST PROCESS
All tests passed for PROD

DEPLOYMENT SIMULATION
Deploying to Production environment...

BUILD SUCCESSFUL
Branch: main
Environment: PROD

---

## 10. Important Learning Points

### Multibranch Pipeline

A Multibranch Pipeline automatically discovers
branches in a source code repository.

Each branch containing a Jenkinsfile can have
its own pipeline execution.

### Branch-Based Execution

The BRANCH_NAME variable helps identify
the branch being executed.

### Environment-Based Configuration

Different branches use different configuration files.

### Declarative Pipeline

The pipeline uses:

- pipeline
- agent
- environment
- options
- stages
- stage
- steps
- script
- post

### Groovy Scripting

The switch statement is used to identify the
correct environment.

### Shell Integration

Jenkins executes external shell scripts
using the sh step.

---

## 11. Important Notes

1. This is a learning project.
2. Deployment is simulated.
3. No actual servers are modified.
4. All five branches should contain the Jenkinsfile.
5. Each branch should contain the corresponding
   environment configuration file.
6. Jenkins requires an appropriate agent with
   Git, Bash and shell execution support.
7. The project uses a Linux-based agent.

---

## 12. Future Enhancements

Possible improvements:

1. Add branch-specific approval stages.
2. Add unit testing.
3. Integrate Maven.
4. Generate test reports.
5. Archive build artifacts.
6. Add Docker image creation.
7. Integrate SonarQube.
8. Add credentials management.
9. Add deployment using SSH.
10. Integrate Kubernetes deployment.
11. Add production approval gates.
12. Add Slack notifications.

---

## 13. Project Learning Goal

By completing this project, we should understand
how Jenkins Multibranch Pipeline discovers Git
branches and executes environment-specific
pipelines using a common Jenkinsfile.

