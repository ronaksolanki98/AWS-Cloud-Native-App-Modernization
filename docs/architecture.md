# Architecture

## Purpose

This refactored repository models a clean cloud-native delivery workflow for a Java web application backed by AWS managed services.

## Delivery Flow

```mermaid
flowchart LR
  Dev["Developer"] --> GitHub["GitHub Repository"]
  GitHub --> Actions["GitHub Actions"]
  Actions --> Build["Docker Build"]
  Build --> ECR["Amazon ECR"]
  ECR --> Deploy["Kubernetes Deployment"]
  Deploy --> App["Application Pods"]
  App --> RDS["Amazon RDS MySQL"]
  App --> Cache["Amazon ElastiCache Memcached"]
  App --> MQ["Amazon MQ RabbitMQ"]
  User["End User"] --> Ingress["Ingress / Load Balancer"]
  Ingress --> App
```

## Platform Design

- `infrastructure/terraform/` provisions networking, security boundaries, and managed services.
- `docker/` packages the application artifact into a runnable Tomcat image.
- `kubernetes/` defines the runtime deployment, scaling, service exposure, and rollout shape.
- `.github/workflows/` codifies the validation, build, publish, and deploy path.
- `configs/` holds safe templates only; generated runtime files are kept out of version control.

## Separation of Concerns

- Infrastructure provisioning is handled by Terraform.
- Runtime deployment is handled by Kubernetes manifests and overlays.
- Build and release orchestration is handled by GitHub Actions.
- Secrets are injected at runtime, never committed to source control.

## Security Improvements Over the Original Runbook

- removed hardcoded database and broker credentials
- replaced real-looking service endpoints with placeholders
- standardized secret management through environment variables, Terraform vars, GitHub secrets, and Kubernetes secrets
- documented least-privilege AWS access using GitHub OIDC role assumption

## Legacy Reference Assets

The original project screenshots are preserved for historical context under [docs/assets/images](/Users/ronaksolanki/Desktop/Project-04_Re-Architecting%20Web%20App%20on%20AWS%20Cloud%5BCloud%20Native%5D/docs/assets/images).
