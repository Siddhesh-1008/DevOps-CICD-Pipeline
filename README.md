# DevOps CI/CD Pipeline – Static Website Deployment

**Created and customized by [Siddhesh Sawant](https://github.com/Siddhesh-1008)** as a hands-on DevOps learning project for internship and technical interview preparation.

This project brings together a static frontend application and an automated delivery workflow using Jenkins, Docker, Terraform, AWS, Kubernetes, and Nginx.

## Project overview

The pipeline is designed to take application files from GitHub, build a Docker image, publish the image to a container registry, and deploy the application to Kubernetes. Terraform configuration is included to describe AWS infrastructure for the Jenkins host.

The repository includes the static frontend build, Docker and Nginx configuration, Jenkins pipeline, Kubernetes manifests, and Terraform infrastructure files.

## Architecture

```mermaid
flowchart TD
    A[Developer pushes code] --> B[GitHub Repository]
    B --> C[Jenkins CI/CD Pipeline]
    C --> D[Checkout source]
    D --> E[Build Docker image]
    E --> F[Docker Hub Registry]
    F --> G[Kubernetes Deployment on AWS EKS]
    G --> H[Kubernetes LoadBalancer Service]
    H --> I[Nginx serves static website]
    J[Terraform] --> K[AWS infrastructure for Jenkins]
    K --> C
    G -. monitoring .-> L[Prometheus]
    L --> M[Grafana Dashboard]
```

## Technology stack

| Area | Technology | Purpose |
|---|---|---|
| Source control | Git, GitHub | Store source code and track changes |
| CI/CD | Jenkins | Automate checkout, image build, publish, and deployment stages |
| Containerization | Docker | Package the static website and Nginx configuration |
| Container registry | Docker Hub | Store and distribute container images |
| Infrastructure as Code | Terraform | Define AWS infrastructure resources |
| Cloud | AWS | Host infrastructure and Kubernetes environment |
| Orchestration | Kubernetes / Amazon EKS | Manage application deployment and service exposure |
| Web server | Nginx | Serve the static frontend |
| Monitoring | Prometheus, Grafana | Metrics collection and visualization |

## Repository structure

| Path | Purpose |
|---|---|
| `Jenkinsfile` | Declarative pipeline for checkout, Docker build, registry login/push, and Kubernetes apply |
| `Dockerfile` | Builds an Nginx image containing the static frontend |
| `nginx.conf` | Nginx server configuration |
| `dist/` | Static frontend entry point, bundled JavaScript, CSS, SVG, and image assets |
| `k8s/deployment.yaml` | Kubernetes Deployment manifest |
| `k8s/service.yaml` | Kubernetes LoadBalancer Service manifest |
| `terraform/main.tf` | AWS security group and EC2 instance resources |
| `terraform/provider.tf` | AWS provider configuration |
| `terraform/outputs.tf` | Terraform output values |
| `.gitignore` | Git ignore rules |

## CI/CD workflow

1. A developer pushes source changes to the GitHub repository.
2. Jenkins checks out the configured branch.
3. Jenkins builds a Docker image using the repository's Dockerfile.
4. Jenkins authenticates to the container registry using a Jenkins credential.
5. Jenkins pushes the image to the registry.
6. Jenkins applies the Kubernetes Deployment and Service manifests.
7. Kubernetes runs the application containers and exposes the application through a LoadBalancer Service.
8. Nginx serves the static frontend content from the container.

## Infrastructure provisioning

The Terraform configuration defines an AWS security group and an EC2 instance intended for the Jenkins host. The AWS provider is configured for the `ap-south-1` region.

## Configuration before use

- Set `YOUR_DOCKERHUB_USERNAME` in the Jenkinsfile and Kubernetes Deployment manifest to the Docker Hub namespace that will host the image.
- Configure the Jenkins credential ID `docker-creds` with the appropriate registry credentials.
- Review the AWS region, AMI, instance type, key pair, and security-group ingress rules against the target environment.
- Restrict the current broad ingress CIDR ranges before exposing any infrastructure publicly.

## Project outcome

This project demonstrates how source control, CI/CD automation, containerization, infrastructure provisioning, Kubernetes orchestration, and web serving fit together in a static website delivery workflow.

## Maintainer

**Siddhesh Sawant**  
GitHub: [Siddhesh-1008](https://github.com/Siddhesh-1008)
