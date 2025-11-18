# 3-Tier EKS Fullstack Project (ZIP)

This archive contains a ready-to-use project for deploying a simple PHP 3-tier application on AWS EKS.

## Contents
- 3tier-eks-app/  (PHP app + Dockerfile)
- infra-terraform/  (Terraform to provision VPC, EKS, RDS)
- k8s/  (Kubernetes manifests: Deployment, Service, Ingress)
- Jenkinsfile  (CI/CD example)
- README.md  (this file)

## Important
- **This Terraform will create billable resources** (EKS control plane, worker nodes, NAT gateway, RDS). Destroy after use.
- Replace placeholders like `<AWS_ACCOUNT_ID>`, `<ECR_REPO_URI>`, `<REGION>` and secrets before running.
- Do not store real secrets in this repo; use terraform.tfvars or Secrets Manager.

## Quick start (high level)
1. Edit `infra-terraform/terraform.tfvars.example` and save as `terraform.tfvars`.
2. Run `terraform init` && `terraform apply` inside infra-terraform.
3. Push Docker image to ECR and update `k8s/deployment.yaml` image value.
4. `kubectl apply -f k8s/` to deploy app.
