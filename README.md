# DevOps CI/CD Pipeline – Static Website Deployment

This repository contains an adapted copy of the **Staticfiles-CICD** project, originally published by [saran02-Git](https://github.com/saran02-Git/Staticfiles-CICD). The original project and implementation are credited to the upstream author. This repository is maintained by [Siddhesh-1008](https://github.com/Siddhesh-1008) for study and interview preparation.

## Project overview

The project demonstrates a CI/CD workflow for packaging a static web application into a Docker image and deploying it to Kubernetes. Its configuration files cover Jenkins pipeline automation, Docker image creation, Terraform-based AWS EC2 security-group/instance provisioning, Kubernetes Deployment and LoadBalancer Service resources, and Nginx static-file serving.

**Repository status:** The upstream repository contains 84 tracked files, including frontend build assets and Terraform configuration. This customized repository currently contains only the README, Jenkinsfile, and Kubernetes Deployment manifest; the remaining source files have not yet been copied. No commands, builds, tests, or deployments have been run. The upstream Terraform state backup is intentionally excluded for security. This is a source-copy/customization task, not a claim of a completed or verified deployment.

## Architecture represented by the configuration

GitHub → Jenkins → Docker build → Docker registry → Kubernetes Deployment/Service → Nginx-served static application

Terraform configuration in `terraform/` separately describes AWS infrastructure resources for a Jenkins host.

## Technology stack

- **Source control:** Git, GitHub
- **CI/CD:** Jenkins Declarative Pipeline
- **Containerization:** Docker
- **Infrastructure as Code:** Terraform, AWS provider
- **Orchestration:** Kubernetes
- **Web server:** Nginx
- **Application artifact:** Static frontend files under `dist/`

The upstream README also mentions Amazon EKS, Docker Hub, Grafana, and Prometheus in its described workflow. Those services are not fully configured by the files in this repository, so treat them as upstream project context rather than verified components of this copy.

## Upstream project structure (reference)

The following describes the upstream project layout; not all of these files have been transferred into this repository yet.

## Repository structure

| Path | Purpose |
|---|---|
| `Jenkinsfile` | Declarative pipeline stages for checkout, image build, registry login/push, and Kubernetes apply |
| `Dockerfile` | Builds an Nginx image containing the static frontend |
| `nginx.conf` | Nginx server configuration |
| `dist/` | Built static website assets |
| `k8s/deployment.yaml` | Kubernetes Deployment manifest |
| `k8s/service.yaml` | Kubernetes LoadBalancer Service manifest |
| `terraform/main.tf` | AWS security group and EC2 instance resources |
| `terraform/provider.tf` | AWS provider region configuration |
| `terraform/outputs.tf` | Public IP output |
| `.gitignore` | Git ignore rules |

## Pipeline stages described by Jenkinsfile

1. **Checkout** – checks out the configured GitHub branch.
2. **Build Image** – builds a Docker image using the repository Dockerfile.
3. **Docker Login** – authenticates using a Jenkins credential named `docker-creds`.
4. **Push Image** – pushes the image to the configured container registry.
5. **Deploy to Kubernetes** – applies the Deployment and Service manifests using `kubectl`.

## Configuration notes

- Replace `YOUR_DOCKERHUB_USERNAME` in the Jenkinsfile and Kubernetes Deployment manifest with a Docker Hub namespace before using the pipeline.
- Configure the Jenkins credential ID `docker-creds` with appropriate registry credentials before any pipeline execution.
- Review AWS region, AMI, instance type, key pair, and security-group ingress rules before using the Terraform files.
- The Terraform configuration currently allows SSH, Jenkins HTTP, and HTTP ingress from `0.0.0.0/0`. Restrict these CIDR ranges before any real deployment.
- The upstream Terraform state backup is intentionally not included. Terraform state files should not be committed to source control.

## Attribution

- **Upstream DevOps repository:** [saran02-Git/Staticfiles-CICD](https://github.com/saran02-Git/Staticfiles-CICD)
- **Original application source referenced upstream:** [Vennilavanguvi/Trend](https://github.com/Vennilavanguvi/Trend)
- **Customized repository:** [Siddhesh-1008/DevOps-CICD-Pipeline](https://github.com/Siddhesh-1008/DevOps-CICD-Pipeline)

This copy retains the upstream project structure and application artifacts, with repository-specific documentation and identity/configuration references adjusted. Refer to the upstream repository for original project history.
