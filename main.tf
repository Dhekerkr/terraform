terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_ses_email_identity" "sender" {
  email = var.ses_sender_email
}

module "vpc" {
  source = "./modules/vpc"

  project_name          = var.project_name
  vpc_cidr              = var.vpc_cidr
  public_subnet_1_cidr  = var.public_subnet_1_cidr
  public_subnet_2_cidr  = var.public_subnet_2_cidr
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
  az_1                  = var.az_1
  az_2                  = var.az_2
}

module "s3" {
  source = "./modules/s3"

  project_name = var.project_name
  source_dir   = "${path.root}/src"
}

module "ec2_role_allow_s3" {
  source = "./modules/ec2_role_allow_s3"

  project_name  = var.project_name
  s3_bucket_arn = module.s3.bucket_arn
}

module "rds" {
  source = "./modules/rds"

  project_name         = var.project_name
  db_name              = var.db_name
  db_user              = var.db_user
  db_password          = var.db_password
  db_allocated_storage = var.db_allocated_storage
  vpc_id               = module.vpc.vpc_id
  private_subnet_ids   = module.vpc.private_subnet_ids
  private_cidr_blocks  = [var.private_subnet_1_cidr, var.private_subnet_2_cidr]
}

module "alb_asg" {
  source = "./modules/alb_asg"

  project_name          = var.project_name
  region                = var.region
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  private_subnet_ids    = module.vpc.private_subnet_ids
  instance_type         = var.instance_type
  path_to_public_key    = var.path_to_public_key
  bucket_name           = module.s3.bucket_name
  instance_profile_name = module.ec2_role_allow_s3.instance_profile_name
  db_host               = module.rds.db_endpoint
  db_name               = var.db_name
  db_user               = var.db_user
  db_password           = var.db_password
  ses_sender_email      = var.ses_sender_email
  ses_recipient_email   = var.ses_recipient_email
  ssh_cidr              = var.ssh_cidr

  depends_on = [aws_ses_email_identity.sender]
}

module "cloudwatch_cpu_alarms" {
  source = "./modules/cloudwatch_cpu_alarms"

  project_name          = var.project_name
  asg_name              = module.alb_asg.asg_name
  scale_up_policy_arn   = module.alb_asg.scale_up_policy_arn
  scale_down_policy_arn = module.alb_asg.scale_down_policy_arn
}
