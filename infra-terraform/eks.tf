module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.9.0"          # Module version, DO NOT change

  cluster_name    = var.cluster_name    # Cluster name
  cluster_version = "1.32"              # Kubernetes version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  cluster_endpoint_public_access = true

  managed_node_groups = {
    default = {
      desired_capacity = 2
      max_capacity     = 3
      min_capacity     = 1
      instance_types   = ["t3.medium"]
    }
  }
}
