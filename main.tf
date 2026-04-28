provider "aws" {
  region = var.aws_region
}
# =====================================================
# VPC MODULE 
# =====================================================

module "vpc" {
  source             = "../modules/vpc"
  vpc_name           = var.vpc_name
  vpc_cidr           = var.vpc_cidr
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  azs                = var.azs
  enable_nat_gateway = var.enable_nat_gateway
  create_eip         = var.create_eip
  create_ec2_sg      = var.create_ec2_sg
  # Custom EC2 ingress rules
  ec2_ingress_rules = var.ec2_ingress_rules
  db_port           = var.db_port
}

# =====================================================
# ECS PLATFORM MODULE
# =====================================================

module "ecs" {
  source       = "../modules/ecs"
  region       = var.aws_region
  cluster_name = "my-ecs"

  vpc_id              = module.vpc.vpc_id
  assign_public_ip    = var.assign_public_ip
  public_subnets      = module.vpc.public_subnet_ids
  ecs_security_groups = [module.vpc.ec2_sg_id]
  alb_security_groups = [module.vpc.ec2_sg_id]
  services            = var.services
  enable_autoscaling  = var.enable_autoscaling
  autoscaling         = var.autoscaling
}