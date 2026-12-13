# Jenkins CI/CD Pipeline with Docker

## Project Overview

This project demonstrates a basic CI/CD (Continuous Integration and Continuous Deployment) pipeline using Jenkins, GitHub, and Docker.

The purpose of this project is to automate the process of building, testing, and deploying a simple HTML website using DevOps tools.

## Objectives

- Understand the CI/CD pipeline.
- Manage source code using GitHub.
- Automate builds using Jenkins.
- Build Docker images.
- Deploy a website using Docker containers.

## Tools and Technologies Used

| Tool | Purpose |
|---|---|
| GitHub | Source code management |
| Jenkins | CI/CD automation |
| Docker | Containerization |
| HTML | Website development |
| Nginx | Web server |
| Java JDK 21 | Jenkins runtime |
| Windows | Operating system |

## Project Structure

```text
jenkins-cicd-project/
│
├── index.html
├── Dockerfile
└── Jenkinsfile
```

## Implementation Steps

### 1. GitHub Repository

Created a GitHub repository to store the project files and manage source code.

Repository Link:

https://github.com/saprepurva7-hash/jenkins-cicd-project

### 2. Jenkins Setup

Installed and configured Jenkins to automate the CI/CD pipeline.

Created a Jenkins Pipeline job connected to the GitHub repository.

### 3. Docker Configuration

Created a Dockerfile using Nginx as the web server.

```dockerfile
FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
```

### 4. Jenkins Pipeline

Created a Jenkinsfile containing three main stages:

- **Build:** Builds the Docker image.
- **Test:** Checks whether the Docker image was created successfully.
- **Deploy:** Runs the website inside a Docker container.

### 5. Docker Deployment

Built the Docker image using:

```bash
docker build -t my-devops-website .
```

Started the container using:

```bash
docker run -d -p 8082:80 --name my-website my-devops-website
```

Website URL:

http://localhost:8082

## CI/CD Workflow

```text
GitHub Repository
       |
       v
     Jenkins
       |
       v
   Build Stage
       |
       v
    Test Stage
       |
       v
   Deploy Stage
       |
       v
  Docker Container
       |
       v
   Website Running
```

## Project Outcome

Successfully configured a basic Jenkins CI/CD pipeline integrated with GitHub and Docker.

The project demonstrates:

- Source code management through GitHub.
- Automated pipeline execution using Jenkins.
- Docker image creation.
- Website deployment using an Nginx Docker container.

## Conclusion

This project provided practical experience with DevOps tools and helped develop an understanding of CI/CD automation, containerization, and application deployment.

## Author

**Purva Sapre**

DevOps Internship – Task 2
