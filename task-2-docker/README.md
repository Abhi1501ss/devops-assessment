# Task 2 - Docker Containerization and Deployment

## Objective

Containerize a web application using Docker, deploy it
using Nginx, and verify its functionality, container
lifecycle, and resource utilization.

## Environment

- Operating System: Ubuntu 26.04.1 LTS (WSL2)
- Docker Version: 29.10.2
- Web Server: Nginx 1.31.11
- Base Image: nginx:alpine
- Application: HTML and CSS
- Editor: Visual Studio Code

## Project Structure

```text
task-2-docker/
├── index.html
├── Dockerfile
└── README.md
```

## Dockerfile

```dockerfile
FROM nginx:alpine

LABEL maintainer="Abhishek Dilip Shelar"

WORKDIR /usr/share/nginx/html

COPY index.html .

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

## Implementation

### 1. Build Docker Image

```bash
docker build -t devops-demo:v1 .
```

Verify the image:

```bash
docker images
```

The Docker image was built successfully with the
name devops-demo and tag v1.

### 2. Run Docker Container

```bash
docker run -d --name devops-container -p 8080:80 devops-demo:v1
```

Verify the running container:

```bash
docker ps
```

The container was successfully deployed in detached
mode with host port 8080 mapped to container port 80.

### 3. Access the Application

Open the following URL in a browser:

http://localhost:8080

The DevOps Demo Application was displayed successfully.

### 4. HTTP Response Verification

```bash
curl -I http://localhost:8080
```

Result:

```text
HTTP/1.1 200 OK
Server: nginx/1.31.11
Content-Type: text/html
```

The HTTP response confirmed that the application
was accessible and functioning correctly.

### 5. Container Logs

```bash
docker logs devops-container
```

The logs confirmed successful Nginx initialization,
worker process startup, and successful HTTP requests.

A favicon.ico request returned HTTP 404 because
no favicon file was provided. This did not affect
the main application functionality.

### 6. Container Lifecycle Testing

Stop the container:

```bash
docker stop devops-container
```

Verify the stopped container:

```bash
docker ps -a
```

Start the container again:

```bash
docker start devops-container
```

Verify the running status:

```bash
docker ps
```

Verify application availability after restarting:

```bash
curl -I http://localhost:8080
```

The container stopped with exit code 0 and restarted
successfully. The application returned HTTP 200 OK
after restarting.

### 7. Container Inspection

```bash
docker inspect devops-container --format 'Name={{.Name}} Image={{.Config.Image}} Status={{.State.Status}}'
```

Result:

```text
Name=/devops-container
Image=devops-demo:v1
Status=running
```

### 8. Port Mapping Verification

```bash
docker port devops-container
```

Result:

```text
80/tcp -> 0.0.0.0:8080
80/tcp -> [::]:8080
```

### 9. Resource Monitoring

```bash
docker stats --no-stream devops-container
```

Observed resource usage:

| Resource | Observed Value |
|---|---|
| CPU Usage | 0.00% |
| Memory Usage | 8.098 MiB |
| Memory Limit | 3.701 GiB |
| Memory Percentage | 0.21% |
| Processes | 9 |

These values represent a snapshot taken during testing.

### 10. Verify Application Files

```bash
docker exec devops-container ls -lh /usr/share/nginx/html
```

The index.html file was successfully verified
inside the running container.

## Test Results

| Test Case | Result |
|---|---|
| Docker Image Build | PASS |
| Docker Image Verification | PASS |
| Container Deployment | PASS |
| Port Mapping | PASS |
| Browser Application Testing | PASS |
| HTTP Response Verification | PASS |
| Container Logs Verification | PASS |
| Container Stop | PASS |
| Container Start | PASS |
| HTTP Response After Restart | PASS |
| Container Inspection | PASS |
| Resource Monitoring | PASS |
| Application File Verification | PASS |

## Evidence

All execution screenshots are available in the
evidence/docker directory.

- [HTML File](../evidence/docker/00_html_file.png)
- [Dockerfile](../evidence/docker/00_dockerfile.png)
- [Docker Build](../evidence/docker/01_docker_build.png)
- [Docker Images](../evidence/docker/02_docker_images.png)
- [Running Container](../evidence/docker/03_container_running.png)
- [Browser Application](../evidence/docker/04_application_browser.png)
- [HTTP Response](../evidence/docker/05_http_response.png)
- [Container Logs](../evidence/docker/06_container_logs.png)
- [Lifecycle Testing](../evidence/docker/07_lifecycle_testing.png)
- [Container Inspection](../evidence/docker/08_container_inspection.png)

## Security Considerations

- Used a lightweight Alpine-based Nginx image.
- Used a dedicated container for application deployment.
- Restricted Windows Firewall permission to trusted
  private networks as part of local testing.
- No sensitive credentials were included in the Dockerfile.
- The published port is bound to all host interfaces.
  For local-only deployment, binding to 127.0.0.1
  is preferable.
- A fixed image version or digest is recommended
  for reproducible production builds.

## Conclusion

The web application was successfully containerized
and deployed using Docker and Nginx.

The tested operations, including image building,
container deployment, HTTP verification, lifecycle
management, inspection, and resource monitoring,
were completed successfully.

## Author

Abhishek Dilip Shelar