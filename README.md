
# DevOps Technical Assessment

## Candidate Details

- **Name:** Abhishek Dilip Shelar
- **Qualification:** Master of Computer Applications (MCA)

## Project Overview

This repository contains the implementation of three DevOps technical assessment tasks covering Linux shell scripting, Docker containerization, and Jenkins CI/CD automation.

## Technologies Used

- Ubuntu Linux
- Bash Shell Scripting
- Docker
- Jenkins
- Git and GitHub
- HTML
- OpenJDK 21

## Repository Structure

```text
devops-assessment/
├── task-1-linux/
│   ├── log_cleanup.sh
│   └── README.md
├── task-2-docker/
│   ├── Dockerfile
│   ├── index.html
│   └── README.md
├── task-3-jenkins/
│   ├── app/
│   │   └── index.html
│   ├── Jenkinsfile
│   └── README.md
├── evidence/
├── .gitignore
└── README.md
```

## Task 1 - Linux Shell Scripting

Implemented a Bash shell script for log file cleanup and Linux system administration.

### Deliverables

- Log cleanup shell script
- Task-specific documentation

[View Linux Task](task-1-linux/)

## Task 2 - Docker Containerization

Implemented containerization of a sample HTML web application using Docker.

### Deliverables

- Dockerfile
- Sample HTML application
- Task-specific documentation

[View Docker Task](task-2-docker/)

## Task 3 - Jenkins CI/CD Pipeline

Implemented an automated Jenkins declarative pipeline integrated with GitHub.

### Pipeline Stages

1. Checkout - Fetch source code from GitHub.
2. Validate - Verify application files.
3. Build - Generate and archive the application package.
4. Deploy - Deploy the application to a local test directory.
5. Post Actions - Report pipeline execution status.

### Pipeline Features

- Automatic SCM polling every five minutes
- GitHub repository integration
- Application validation
- Build artifact generation and archiving
- Local deployment verification
- Failure handling
- Pipeline execution timeout
- Concurrent build prevention
- Timestamped console logs

### Troubleshooting and Recovery

The following failure scenarios were tested:

- Application validation failure
- Invalid Git branch configuration
- Incorrect application directory path

The pipeline was restored and successfully executed after correcting the tested failure conditions.

### Final Jenkins Build Results

| Build | Result |
|-------|--------|
| #1 | SUCCESS |
| #2 | FAILURE |
| #3 | SUCCESS |
| #4 | FAILURE |
| #5 | SUCCESS |
| #6 | FAILURE |
| #7 | SUCCESS |
| #8 | SUCCESS |

The failed builds demonstrate troubleshooting and failure-handling scenarios.

[View Jenkins Task](task-3-jenkins/)

[View Jenkins Evidence - 49 Screenshots](evidence/jenkins/)

## Execution Instructions

Refer to the individual task README files for implementation details, commands, and execution instructions.

## Evidence and Documentation

Assessment evidence and screenshots are available in the evidence directory.

[View Assessment Evidence](evidence/)

## AI Assistance Disclosure

ChatGPT was used for guidance, code generation,
troubleshooting, debugging, and documentation.
The commands were executed and the results were
verified by me in my local test environment.

## Conclusion

This assessment demonstrates practical implementation of Linux automation, Docker containerization, Git version control, Jenkins CI/CD pipelines, application deployment, and troubleshooting.

## Author

Abhishek Dilip Shelar
