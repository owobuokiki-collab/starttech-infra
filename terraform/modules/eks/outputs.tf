output "cluster_name" {
  value = aws_eks_cluster.starttech_cluster.name
}

output "cluster_endpoint" {
  value = aws_eks_cluster.starttech_cluster.endpoint
}

output "cluster_certificate_authority" {
  value = aws_eks_cluster.starttech_cluster.certificate_authority[0].data
}

output "alb_dns_name" {
  value = aws_lb.backend.dns_name
}

output "alb_arn" {
  value = aws_lb.backend.arn
}

output "cluster_security_group_id" {
  value = aws_eks_cluster.starttech_cluster.vpc_config[0].cluster_security_group_id
}
