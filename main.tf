terraform {
  required_version = ">= 1.5.7"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

// S3 backend for remote state storage
  backend "s3" {
    bucket = "skillorea-terraform-statefiles-backup"   
    key    = "global/terraform.tfstate"             
    region = "ap-south-1"                         
    encrypt = true
  }
}

// AWS provider
provider "aws" {
  region  = var.aws_region
}

# -----------------------------
# CALL THE VPC MODULE
# -----------------------------
module "vpc" {
  source = "./modules/vpc"

  vpc_name             = var.vpc_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  create_nat_gateway   = var.create_nat_gateway
  tags                 = var.tags
}

module "ec2" {
  source              = "./modules/ec2"
  vpc_id              = var.vpc_id
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  subnet_id           = var.subnet_id
  key_name            = var.key_name
  associate_public_ip = var.associate_public_ip
  security_group_id   = var.security_group_id
  volume_size         = var.volume_size
  volume_type         = var.volume_type
  instance_name       = var.instance_name
  tags                = var.tags

  # 👇 Pass user_data_file variable
  user_data_file      = var.user_data_file
}

# -----------------------------
# CALL THE EKS MODULE
# -----------------------------
module "eks" {
  source = "./modules/eks"

  cluster_name       = "skillorea-stage-eks"
  cluster_version    = "1.32"
  private_subnet_ids = module.vpc.private_subnet_ids
  node_instance_type = "t3a.large"
  desired_size       = 1
  min_size           = 1
  max_size           = 1
  tags               = var.tags
}
