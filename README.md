# Re-Architecting a Web Application on AWS Cloud Native

This repository is a production-style DevOps delivery repo for a Java web application running on AWS-managed services and deployed as a containerized workload on Kubernetes.

The original project content was a manual console walkthrough. It has been refactored into a cleaner, recruiter-ready repository with standardized infrastructure, deployment manifests, CI/CD automation, security-safe configuration templates, and maintainable documentation.

## Project Overview

The platform provisions and connects the following layers:

- AWS networking, security groups, and managed data services
- Container build and image publishing
- Kubernetes deployment manifests for the application runtime
- GitHub Actions CI/CD for validation, image build, and deployment
- Environment-driven configuration with no hardcoded secrets

## Architecture

High-level flow:

`Developer -> GitHub -> GitHub Actions -> Container Build -> Registry -> Kubernetes Deploy -> Application -> AWS Managed Services`

Application dependencies:

- Amazon RDS for MySQL
- Amazon ElastiCache for Memcached
- Amazon MQ for RabbitMQ
- Kubernetes ingress for application traffic

For the detailed architecture and deployment flow, see [docs/architecture.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/docs/architecture.md).

## Tech Stack

- AWS
- Terraform
- Kubernetes with Kustomize overlays
- Docker
- GitHub Actions
- Bash automation
- Java/Tomcat container packaging

## Repository Structure

```text
.
├── app/                         # Application delivery notes and expected artifact layout
├── ci-cd/                       # Pipeline design and operating notes
├── configs/                     # Safe config templates for runtime configuration
├── docker/                      # Container build and local dependency compose file
├── docs/                        # Architecture, setup, and supporting assets
├── infrastructure/terraform/    # Terraform modules and production environment stack
├── kubernetes/                  # Base manifests and production overlay
├── scripts/                     # Validation and config-rendering scripts
├── tests/                       # Placeholder for smoke/integration test assets
├── .github/workflows/           # CI/CD workflow definitions
├── .env.example                 # Local environment variable template
├── .gitignore
├── .editorconfig
└── Makefile
```

## Setup

1. Copy the environment template and populate real values:

   ```bash
   cp .env.example .env
   ```

2. Review [docs/setup.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/docs/setup.md) and export the required variables.
3. Render the application config template:

   ```bash
   ./scripts/render-config.sh
   ```

4. Build or place the application artifact expected by the container packaging flow:

   ```bash
   mkdir -p app/artifacts
   # place ROOT.war in app/artifacts/
   ```

5. Validate the repo before deployment:

   ```bash
   make validate
   ```

## Running Locally

Local development in this repo is focused on dependency bring-up and config validation:

```bash
docker compose -f docker/compose.yaml up -d
./scripts/render-config.sh
```

The compose stack starts MySQL, Memcached, and RabbitMQ so the application can be tested locally when the Java artifact is available.

## Deployment

### Infrastructure

```bash
cd infrastructure/terraform/environments/production
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

### Application

The standard promotion path is:

1. Push code to GitHub
2. CI validates Terraform, shell scripts, and Kubernetes manifests
3. CD builds and pushes the application image to ECR
4. CD updates the Kubernetes deployment image and waits for rollout

## CI/CD

The main pipeline is defined in [.github/workflows/ci-cd.yml](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/.github/workflows/ci-cd.yml).

It implements:

- Validation: shell scripts, Terraform formatting, Kustomize rendering
- Build: Docker image build
- Publish: ECR image push
- Deploy: Kubernetes rollout using AWS credentials and cluster access

Pipeline details and required GitHub secrets are documented in [ci-cd/pipeline.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/ci-cd/pipeline.md).

## Environment Variables

Use [.env.example](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/.env.example) as the source of truth for local setup.

Sensitive values must come from:

- local `.env` files that are not committed
- GitHub Actions secrets
- Kubernetes secrets
- Terraform `terraform.tfvars` files kept out of version control

## Documentation

- [docs/architecture.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/docs/architecture.md)
- [docs/setup.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/docs/setup.md)
- [app/README.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/app/README.md)
- [ci-cd/pipeline.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/ci-cd/pipeline.md)

## Future Improvements

- Add automated integration tests against an ephemeral environment
- Replace static Kubernetes secrets with External Secrets or AWS Secrets Manager CSI
- Add Terraform remote state and state locking bootstrap automation
- Introduce Helm packaging if environment count grows
- Add observability stack wiring for metrics, logs, and traces
