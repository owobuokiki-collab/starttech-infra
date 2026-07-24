terraform {
  required_version = ">= 1.5.0"

   backend "s3" {
    bucket  = "starttech-terraform-state-160172541521"
    key     = "terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "networking" {
  source = "./modules/networking"
}

module "eks" {
  source             = "./modules/eks"
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
  public_subnet_ids  = module.networking.public_subnet_ids
}
module "storage" {
  source = "./modules/storage"
}

module "cdn" {
  source                      = "./modules/cdn"
  bucket_regional_domain_name = module.storage.bucket_regional_domain_name
  bucket_arn                  = module.storage.bucket_arn
  bucket_name                 = module.storage.bucket_name
  alb_dns_name                = module.eks.alb_dns_name
}

module "database" {
  source                        = "./modules/database"
  vpc_id                        = module.networking.vpc_id
  private_subnet_ids            = module.networking.private_subnet_ids
  eks_cluster_security_group_id = module.eks.cluster_security_group_id
}
