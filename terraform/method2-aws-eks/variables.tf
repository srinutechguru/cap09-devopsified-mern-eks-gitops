variable "aws_region" {
  description = "AWS region for the DevOpsified MERN stack infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "Private Amazon EKS cluster name"
  type        = string
  default     = "cap09-mern-eks"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.90.0.0/16"
}

variable "domain_name" {
  description = "Route 53 domain name for ALB mapping"
  type        = string
  default     = "mern.srinutechguru.com"
}
