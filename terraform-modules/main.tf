module "vpc" {
  source = "./modules/vpc"
  aws_region = var.aws_region

}

module "security" {
  source = "./modules/security"

  Hub_VPC_id = module.vpc.Hub_VPC_id
  Hub_VPC_public_subnet_id = module.vpc.Hub_VPC_public_subnet_id
  Hub_VPC_private_subnet_id = module.vpc.Hub_VPC_private_subnet_id

}

module "ec2" {
  source = "./modules/ec2"

  Hub_VPC_id = module.vpc.Hub_VPC_id
  Hub_VPC_public_subnet_id = module.vpc.Hub_VPC_public_subnet_id
  Hub_VPC_private_subnet_id = module.vpc.Hub_VPC_private_subnet_id
  Hub_VPC_Public_SG_id = module.security.Hub_VPC_Public_SG_id
  Hub_VPC_Private_SG_id = module.security.Hub_VPC_Private_SG_id
  ami_id = var.ami_id
  keypair_name = var.keypair_name
  instance_type = var.instance_type
}