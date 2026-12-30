
# Task 3 - Jenkins CI/CD Pipeline

## Objective

Implement an automated CI/CD pipeline using Jenkins and GitHub to validate, build, and deploy a sample HTML application, including failure handling and recovery.

## Tools and Technologies

- Ubuntu 26.04.1 LTS
- Jenkins 2.580.3
- Git 2.53.0
- OpenJDK 21
- Bash Shell
- GitHub
- HTML

## Jenkins Plugins

- Git
- Git Client
- Pipeline
- Pipeline: Groovy
- Pipeline: Declarative
- Pipeline Graph View
- Credentials
- Timestamper

## Pipeline Configuration

- Job Name: devops-assessment-pipeline
- Pipeline Definition: Pipeline script from SCM
- SCM: Git
- Branch: */main
- Script Path: task-3-jenkins/Jenkinsfile
- SCM Polling: H/5 * * * *
- Pipeline Timeout: 10 minutes

## Pipeline Stages

### 1. Checkout

Fetches the latest source code from the GitHub repository.

### 2. Validate

Checks whether the index.html file exists and is not empty.

### 3. Build

Creates a compressed application package named devops-app.tar.gz.

The generated artifact is archived in Jenkins with fingerprinting enabled.

### 4. Deploy

Extracts the application package into the local Jenkins deployment directory.

/var/lib/jenkins/devops-lab/deploy/

Verifies the deployed application against the original source file.

### 5. Post Actions

Displays success or failure messages and reports pipeline completion.

## Execution Steps

1. Install Jenkins and the required plugins.
2. Create a Jenkins Pipeline job.
3. Configure the GitHub repository URL.
4. Select the main branch.
5. Configure the Jenkinsfile script path.
6. Save the configuration.
7. Run the initial build.
8. Verify the pipeline stages and console output.
9. Verify the generated artifact and deployment.
10. Push a Git commit to verify automatic SCM polling.

## Failure Handling and Troubleshooting

### Scenario 1 - Application Validation Failure

An intentional application validation failure was introduced.

- Build #2 failed.
- The application was restored.
- Build #3 completed successfully.

### Scenario 2 - Invalid Git Branch

An invalid Git branch was configured to test SCM failure.

- Build #4 failed with Git fetch error code 128.
- The correct main branch was restored.
- Build #5 completed successfully.

### Scenario 3 - Incorrect Application Path

The Jenkinsfile application directory was intentionally changed to an invalid path.

- Build #6 was automatically triggered through SCM polling.
- The validation stage failed.
- Build and Deploy stages were skipped.
- The original Jenkinsfile was restored.
- Build #7 was automatically triggered and completed successfully.

## Build History

| Build | Status | Description |
|-------|--------|-------------|
| #1 | SUCCESS | Initial pipeline execution |
| #2 | FAILURE | Application validation test |
| #3 | SUCCESS | Application recovery |
| #4 | FAILURE | Invalid Git branch test |
| #5 | SUCCESS | Git branch recovery |
| #6 | FAILURE | Incorrect application path test |
| #7 | SUCCESS | Jenkinsfile recovery |
| #8 | SUCCESS | Evidence commit verification |

## Final Deployment Verification

The following checks passed:

- Application package generation
- Artifact archiving
- Application deployment
- Source and deployed file comparison
- Original Jenkinsfile restoration
- Automatic SCM polling
- Pipeline failure handling and recovery

## Screenshots and Evidence

All 49 Jenkins evidence screenshots are available in the following directory:

[View Jenkins Evidence](../evidence/jenkins/)

## Result

The Jenkins CI/CD pipeline was successfully implemented and tested, including automatic build triggering, application validation, artifact generation, local deployment, failure handling, and recovery.

## Author

Abhishek Dilip Shelar
