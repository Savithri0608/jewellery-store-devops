# 💎 Jewellery Store — Cloud-Native DevOps Project

<p align="center">
  <strong>From Application Development to Infrastructure Automation</strong>
</p>

<p align="center">
  A containerized Next.js jewellery e-commerce application with an automated CI pipeline, modular Terraform infrastructure, and Kubernetes deployment configuration.
</p>

---

## 🚀 Project Overview

This project demonstrates how a modern web application can be prepared for cloud-native deployment using DevOps practices.

The Jewellery Store application is built with Next.js and containerized using Docker. GitHub Actions automates application checks, Docker image publishing, and Terraform validation.

The infrastructure is designed around AWS EKS, using modular Terraform code to define networking, IAM permissions, and Kubernetes cluster resources.

**Current project status:** Infrastructure code and deployment manifests are maintained in GitHub. AWS infrastructure provisioning and Kubernetes deployment are not currently enabled.

## 🏗️ Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]

    C --> D[Install Dependencies]
    D --> E[Lint and Build]
    E --> F[Docker Build]
    F --> G[GitHub Container Registry]

    B --> H[Terraform Validation]
    H --> I[Format and Validate]

    subgraph AWS Infrastructure - Defined in Terraform
        J[VPC]
        K[Public and Private Subnets]
        L[IAM Roles]
        M[Amazon EKS]
        J --> K
        K --> M
        L --> M
    end

    G -. Future deployment .-> N[Kubernetes Deployment]
    M -. Future deployment .-> N
```

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Frontend | Next.js, React, TypeScript |
| Styling | Tailwind CSS |
| Backend services | Supabase |
| Containerization | Docker |
| Container Registry | GitHub Container Registry |
| CI/CD | GitHub Actions |
| Infrastructure as Code | Terraform |
| Cloud Platform | AWS |
| Container Orchestration | Kubernetes, Amazon EKS |
| Networking | AWS VPC, Public and Private Subnets |
| IAM | AWS IAM Roles and Policies |

## 📂 Repository Structure

```text
jewellery-store/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── src/
│
├── k8s/
│   ├── namespace.yaml
│   ├── deployment.yaml
│   └── service.yaml
│
├── terraform/
│   ├── versions.tf
│   ├── provider.tf
│   ├── backend.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars.example
│   │
│   └── modules/
│       ├── vpc/
│       ├── iam/
│       └── eks/
│
├── Dockerfile
├── compose.yaml
├── package.json
└── README.md
```

## ⚙️ CI/CD Pipeline

GitHub Actions automates the application build and infrastructure validation processes.

### Application CI

1. Checkout the repository.
2. Set up Node.js 22.
3. Install dependencies using `npm ci`.
4. Run ESLint.
5. Build the Next.js application.
6. Build the Docker image.
7. Publish the image to GitHub Container Registry on pushes to `main`.

**Container image:**

```text
ghcr.io/savithri0608/jewellery-store-devops:latest
```

### Terraform CI

Terraform validation runs independently of the application build.

| Stage | Purpose |
|---|---|
| Format | Check Terraform formatting |
| Initialize | Initialize providers without remote backend |
| Validate | Verify Terraform configuration |

The workflow does not execute `terraform plan` or `terraform apply`.

### Deployment status

The previous EC2 deployment job is currently disabled. EKS provisioning and Kubernetes deployment are also not being executed.

## ☁️ AWS Infrastructure Design

The Terraform configuration is modular to support maintainability and future expansion.

### 1. VPC Module

Designed to create:

- One VPC with CIDR `10.0.0.0/16`
- Two Availability Zones
- Two public subnets
- Two private subnets
- Internet Gateway
- NAT Gateway
- Public and private route tables

### 2. IAM Module

Defines IAM roles and policies for:

- EKS cluster control plane
- EKS worker nodes
- Required AWS service permissions

### 3. EKS Module

Defines:

- Amazon EKS cluster
- Managed node group
- Worker node scaling configuration
- Private subnet placement
- Cluster logging configuration

**Design choice:** Worker nodes are intended to run in private subnets, with outbound internet access through NAT.

## ☸️ Kubernetes Configuration

The `k8s/` directory contains:

| Manifest | Responsibility |
|---|---|
| `namespace.yaml` | Isolates the application namespace |
| `deployment.yaml` | Defines application pods and replicas |
| `service.yaml` | Exposes pods internally through ClusterIP |

The deployment is configured for two application replicas, with resource requests, limits, readiness probes, and liveness probes.

An external ingress and AWS Load Balancer Controller integration are future enhancements.

## 🐳 Docker

The application is packaged into a Docker image for consistent execution across environments.

The image is built through GitHub Actions and published to GHCR.

## 🔐 Security Considerations

- Sensitive configuration is supplied through GitHub Actions secrets.
- Terraform state files and local variable files are excluded through `.gitignore`.
- AWS credentials are not required for the current validation workflow.
- EKS public API access CIDRs must be restricted before actual provisioning.
- Container registry access must be configured appropriately for Kubernetes nodes.
- Production deployments should use versioned Docker image tags.

## 🧪 Run Terraform Validation Locally

Install Terraform and configure the AWS provider version specified in `versions.tf`.

From the project root:

```bash
cd terraform
```

Format the Terraform files:

```bash
terraform fmt -recursive
```

Initialize without configuring the remote backend:

```bash
terraform init -backend=false
```

Validate the configuration:

```bash
terraform validate
```

These commands do not provision AWS resources.

> Do not run `terraform apply` unless you intentionally decide to provision the infrastructure.

## 🎯 Future Improvements

- Configure remote Terraform state using an S3 backend.
- Add Terraform plan review to the CI pipeline.
- Integrate AWS Load Balancer Controller.
- Configure Kubernetes Ingress and external access.
- Add monitoring using Prometheus and Grafana.
- Implement automated EKS deployment.
- Introduce image versioning and rollback strategies.
- Add security scanning using Trivy.

## 💡 What This Project Demonstrates

- Containerizing a Next.js application.
- Automating application builds with GitHub Actions.
- Publishing Docker images to a container registry.
- Designing modular Terraform infrastructure.
- Understanding AWS VPC networking and IAM.
- Preparing Kubernetes deployment manifests.
- Separating CI validation from infrastructure provisioning.

---

<p align="center">
  <strong>Built to demonstrate practical DevOps, AWS, Terraform, Docker, and Kubernetes skills.</strong>
</p>
