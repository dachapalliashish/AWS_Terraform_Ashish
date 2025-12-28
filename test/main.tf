module "vpc" {
  source = "./modules/vpc"

  environment = var.environment
}

module "security" {
  source = "./modules/security"

  vpc_id            = module.vpc.vpc_id
  public_subnet_id  = module.vpc.public_subnet_id
  private_subnet_id = module.vpc.private_subnet_id
}

module "ec2" {
  source = "./modules/ec2"

  vpc_id              = module.vpc.vpc_id
  public_subnet_id    = module.vpc.public_subnet_id
  private_subnet_id   = module.vpc.private_subnet_id
  public_sg_id        = module.security.public_sg_id
  private_sg_id       = module.security.private_sg_id
  key_name            = var.key_name
  ami_id              = var.ami_id
}
