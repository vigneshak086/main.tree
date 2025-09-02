module "network" {
  source = "./modules/network"
  vpc_cidr_block     = var.vpc_cidr_block
  public_subnet_cidr = var.public_subnet_cidr
}

module "security" {
  source = "./modules/security"
  my_ip = var.my_ip
  vpc_id = module.network.vpc_id
}

module "compute" {
  source = "./modules/compute"
  subnet_id         = module.network.public_subnet_id
  security_group_id = module.security.security_group_id
  key_name          = var.key_name
}