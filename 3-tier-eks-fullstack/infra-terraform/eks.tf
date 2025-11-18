module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "21.3.2"

  cluster_name    = var.cluster_name
  cluster_version = "1.32"
  subnets         = module.vpc.private_subnets
  vpc_id          = module.vpc.vpc_id

  enable_irsa = true

  eks_managed_node_groups = {
    default = {
      desired_size   = 2
      min_size       = 1
      max_size       = 3
      instance_types = ["t3.medium"]
      disk_size      = 20
    }
  }

  tags = {
    Project = var.cluster_name
  }
}
