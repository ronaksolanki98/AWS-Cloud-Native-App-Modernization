# CI/CD Pipeline

## Stages

1. `validate`
   - shell script linting with `shellcheck`
   - Terraform format validation
   - Kustomize render check

2. `build-and-push`
   - configure AWS credentials
   - authenticate to Amazon ECR
   - build the application container image
   - push the image tagged with the commit SHA

3. `deploy-production`
   - fetch Kubernetes cluster access with AWS CLI
   - apply manifests from the production overlay
   - update the deployment image
   - wait for rollout completion

## Required GitHub Secrets

- `AWS_ROLE_TO_ASSUME`
- `AWS_REGION`
- `ECR_REPOSITORY`
- `EKS_CLUSTER_NAME`

## Required GitHub Variables

- `K8S_NAMESPACE`

## Security Notes

- No credentials are stored in the repository
- OIDC-based AWS role assumption is preferred over static access keys
- Application secrets should be injected into Kubernetes as secrets, not baked into images
