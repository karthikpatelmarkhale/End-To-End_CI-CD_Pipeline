
# End-to-End CI/CD Pipeline with GitOps on AWS EKS

## Project Overview

In this project, I built an end-to-end CI/CD pipeline to automate the process of building, scanning, and deploying a Java application on Kubernetes.

The main goal of this project is to reduce manual work during application deployment. Whenever application code is updated in GitHub, Jenkins handles the build and CI process, performs code quality checks, scans the Docker image for vulnerabilities, and pushes the image to Docker Hub.

For deployment, I used GitOps with Argo CD. Jenkins updates the Kubernetes manifest files in a GitHub repository, and Argo CD monitors the repository and applies the changes to the Kubernetes cluster.

## Tools and Technologies Used

- **Version Control:** Git, GitHub
- **CI/CD Automation:** Jenkins
- **Build Tool:** Maven
- **Code Quality Analysis:** SonarQube
- **Containerization:** Docker
- **Image Vulnerability Scanning:** Trivy
- **Image Registry:** Docker Hub
- **GitOps / Continuous Delivery:** Argo CD
- **Container Orchestration:** Kubernetes (AWS EKS)
- **Cloud Platform:** AWS

## Project Workflow

The pipeline follows these steps:

1. **Source Code Management:** Application source code is maintained in GitHub.

2. **Jenkins Pipeline:** Jenkins fetches the latest application code from the GitHub repository and starts the CI/CD process.

3. **Build Stage:** Maven compiles the Java application and packages it into a WAR file.

4. **Static Code Analysis:** SonarQube analyzes the source code to identify bugs, code smells, and potential security issues. The pipeline checks the Quality Gate before moving forward.

5. **Docker Image Build and Scan:** Docker builds the application image, and Trivy scans the image for known vulnerabilities.

6. **Push Image to Docker Hub:** After the build and scanning stages, the Docker image is tagged and pushed to Docker Hub.

7. **Update Kubernetes Manifest:** Jenkins updates the image tag in the Kubernetes deployment YAML file and pushes the changes to the GitHub CD repository.

8. **GitOps with Argo CD:** Argo CD monitors the GitHub repository and detects changes in the Kubernetes manifest files.

9. **Deployment on AWS EKS:** Argo CD synchronizes the changes with the Kubernetes cluster and deploys the updated application.

## Architecture

The overall workflow is:

GitHub (Source Code) → Jenkins → Maven Build → SonarQube → Docker Build → Trivy Scan → Docker Hub → GitHub (Kubernetes Manifests) → Argo CD → AWS EKS

## Key Learnings

While working on this project, I gained hands-on experience with:

- Creating Jenkins declarative pipelines.
- Integrating GitHub with Jenkins.
- Building Java applications using Maven.
- Configuring SonarQube and Quality Gates.
- Building and managing Docker images.
- Scanning Docker images using Trivy.
- Pushing Docker images to Docker Hub.
- Automating Kubernetes manifest updates through Jenkins.
- Implementing GitOps using Argo CD.
- Deploying and managing applications on AWS EKS.

## Project Outcome

This project helped me understand how different DevOps tools work together in a real-world CI/CD workflow. I was able to automate the application build, code analysis, container image scanning, and Kubernetes deployment process using Jenkins and GitOps with Argo CD.

