variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "aws_account_id" {
  type        = string
  description = "Your AWS Account ID"
}

variable "cluster_name" {
  type    = string
  default = "3tier-eks"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  type    = list(string)
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "private_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type        = string
  description = "Override in terraform.tfvars or secrets manager"
  sensitive   = true
  default     = "Password123!"
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}
