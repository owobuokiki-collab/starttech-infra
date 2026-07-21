# StartTech Infrastructure

Infrastructure as Code (IaC) for deploying the StartTech platform on AWS using Terraform.

## Overview

This repository provisions cloud infrastructure required for the application.

Infrastructure includes:

- Amazon VPC
- Public & Private Subnets
- Internet Gateway
- NAT Gateway
- Amazon EKS Cluster
- Worker Nodes
- Application Load Balancer
- Amazon ECR Repository
- Amazon S3 Bucket
- Amazon CloudFront Distribution
- Amazon ElastiCache Redis

## Technologies

- Terraform
- AWS
- Amazon EKS
- Amazon ECR
- Amazon CloudFront
- Amazon S3
- GitHub Actions

## Repository Structure

```
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
    ├── networking
    ├── eks
    ├── storage
    ├── database
    └── cdn
```

## Terraform Modules

### Networking

- VPC
- Public Subnets
- Private Subnets
- Route Tables
- Internet Gateway
- NAT Gateway

### EKS

- EKS Cluster
- Node Groups
- IAM Roles
- Security Groups
- Load Balancer

### Storage

- Amazon ECR Repository
- Amazon S3 Bucket

### CDN

- Amazon CloudFront
- Origin Access Control

### Database

- Amazon ElastiCache Redis

## GitHub Actions

The infrastructure workflow automatically:

- Checks Terraform formatting
- Initializes Terraform
- Validates Terraform configuration
- Generates Terraform execution plan

## Deployment

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

## Infrastructure Verification

Useful commands:

```bash
aws eks list-clusters

kubectl get nodes

kubectl get pods

terraform validate

terraform plan
```

## Security

AWS credentials are managed securely using GitHub Secrets.

Sensitive Terraform state files are excluded using `.gitignore`.

## Author

**Owobu Okiki Osemudiame**

Junior DevOps Engineer
