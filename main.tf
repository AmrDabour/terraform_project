# Root main.tf - orchestrates all modules

# VPC Module
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr                = var.vpc_cidr
  project_name           = "AMRO"
  availability_zones     = ["us-east-1a", "us-east-1b"]
  public_subnet_1_cidr   = "10.0.1.0/24"
  public_subnet_2_cidr   = "10.0.2.0/24"
  private_subnet_1_cidr  = "10.0.11.0/24"
  private_subnet_2_cidr  = "10.0.12.0/24"
}

# Security Groups Module
module "security_groups" {
  source = "./modules/security_groups"

  vpc_id       = module.vpc.vpc_id
  project_name = "AMRO"
}

# EC2 Module
module "ec2" {
  source = "./modules/ec2"

  key_name             = var.key_name
  project_name         = "AMRO"
  ami_id              = "ami-0341d95f75f311023"
  instance_type       = "t2.micro"
  public_subnet_1_id  = module.vpc.public_subnet_1_id
  public_subnet_2_id  = module.vpc.public_subnet_2_id
  private_subnet_1_id = module.vpc.private_subnet_1_id
  private_subnet_2_id = module.vpc.private_subnet_2_id
  security_group_id   = module.security_groups.ec2_security_group_id
}

# Load Balancer Module
module "load_balancer" {
  source = "./modules/load_balancer"

  project_name          = "AMRO"
  vpc_id               = module.vpc.vpc_id
  elb_security_group_id = module.security_groups.elb_security_group_id
  public_subnet_1_id   = module.vpc.public_subnet_1_id
  public_subnet_2_id   = module.vpc.public_subnet_2_id
  public_instance_1_id = module.ec2.public_instance_1_id
  public_instance_2_id = module.ec2.public_instance_2_id
}

# S3 Bucket for state (keeping this in root for now)
resource "aws_s3_bucket" "terraform_state" {
  bucket = "amroamraomramor530"

  tags = {
    Name = "AMRO"
  }
}

resource "aws_s3_bucket_versioning" "terraform_state" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "terraform_state" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}