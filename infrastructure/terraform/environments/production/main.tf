module "network" {
  source               = "../../modules/network"
  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}

module "security" {
  source         = "../../modules/security"
  project_name   = var.project_name
  environment    = var.environment
  vpc_id         = module.network.vpc_id
  vpc_cidr_block = var.vpc_cidr
}

module "data" {
  source             = "../../modules/data"
  project_name       = var.project_name
  environment        = var.environment
  private_subnet_ids = module.network.private_subnet_ids
  backend_sg_id      = module.security.backend_sg_id
  db_name            = var.db_name
  db_username        = var.db_username
  db_password        = var.db_password
  rabbitmq_username  = var.rabbitmq_username
  rabbitmq_password  = var.rabbitmq_password
}

module "compute" {
  source       = "../../modules/compute"
  project_name = var.project_name
  environment  = var.environment
}
