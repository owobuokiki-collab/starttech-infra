# ---------------------------
# Subnet Group (private subnets only)
# ---------------------------
resource "aws_elasticache_subnet_group" "starttech" {
  name       = "starttech-redis-subnet-group"
  subnet_ids = var.private_subnet_ids
}

# ---------------------------
# Security Group — allow only EKS worker nodes
# ---------------------------
resource "aws_security_group" "redis" {
  name   = "starttech-redis-sg"
  vpc_id = var.vpc_id

  ingress {
    description     = "Redis from EKS workers"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [var.eks_cluster_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "starttech-redis-sg"
  }
}

# ---------------------------
# ElastiCache Redis (single-node)
# ---------------------------
resource "aws_elasticache_cluster" "starttech_redis" {
  cluster_id           = "starttech-redis"
  engine               = "redis"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 1
  port                 = 6379
  subnet_group_name    = aws_elasticache_subnet_group.starttech.name
  security_group_ids   = [aws_security_group.redis.id]

  tags = {
    Name = "starttech-redis"
  }
}
