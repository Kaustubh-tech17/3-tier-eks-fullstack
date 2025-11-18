output "eks_cluster_name" {
  value = module.eks.cluster_id
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "eks_cluster_certificate_authority_data" {
  value = module.eks.cluster_certificate_authority_data
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.address
}

output "vpc_id" {
  value = module.vpc.vpc_id
}
