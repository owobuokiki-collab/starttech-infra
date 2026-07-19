variable "private_subnet_ids" {
  description = "Private subnet IDs for the EKS node group"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "Public subnet IDs (EKS control plane needs both public+private for API access)"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID for the ALB and security groups"
  type        = string
}
