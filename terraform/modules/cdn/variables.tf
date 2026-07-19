variable "bucket_regional_domain_name" {
  description = "S3 bucket regional domain name (frontend origin)"
  type        = string
}

variable "bucket_arn" {
  description = "S3 bucket ARN, needed for the bucket policy"
  type        = string
}

variable "bucket_name" {
  description = "S3 bucket name, needed for the bucket policy"
  type        = string
}

variable "alb_dns_name" {
  description = "ALB DNS name (backend origin)"
  type        = string
}
