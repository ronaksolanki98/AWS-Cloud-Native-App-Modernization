# Setup Guide

## Prerequisites

- AWS account with permissions to provision VPC, RDS, ElastiCache, Amazon MQ, ECR, and EKS-related access
- Terraform 1.6+
- Docker
- `kubectl`
- access to the application WAR artifact

## 1. Prepare Environment Variables

```bash
cp .env.example .env
```

Populate `.env` with environment-specific values.

## 2. Prepare Terraform Variables

```bash
cd infrastructure/terraform/environments/production
cp terraform.tfvars.example terraform.tfvars
```

Update `terraform.tfvars` with your network ranges, credentials, and certificate ARN.

## 3. Provision Infrastructure

```bash
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

## 4. Render Application Configuration

From the repository root:

```bash
./scripts/render-config.sh
```

## 5. Prepare the Application Artifact

Place the application WAR in:

```text
app/artifacts/ROOT.war
```

## 6. Build the Container

```bash
docker build -f docker/Dockerfile -t vprofile-app:local .
```

## 7. Deploy to Kubernetes

Create the required secret before deploying:

```bash
kubectl -n vprofile create secret generic vprofile-app-secrets \
  --from-literal=DB_PASSWORD=replace-me \
  --from-literal=RABBITMQ_PASSWORD=replace-me
```

Apply the manifests:

```bash
kubectl apply -k kubernetes/overlays/production
kubectl -n vprofile set image deployment/vprofile-app app=<your-ecr-image>
kubectl -n vprofile rollout status deployment/vprofile-app
```

## 8. Enable GitHub Actions Deployment

Configure the repository secrets described in [ci-cd/pipeline.md](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/ci-cd/pipeline.md), then push to the default branch or trigger the workflow manually.
