module "network" {
  source              = "./modules/network"
  environment         = var.environment
  hub_vpc_cidr        = var.hub_vpc_cidr
  app_vpc_cidr        = var.app_vpc_cidr
  allowed_admin_cidr  = var.allowed_admin_cidr
}

module "security" {
  source             = "./modules/security"
  environment        = var.environment
  app_vpc_id         = module.network.app_vpc_id
  app_subnet_cidr    = module.network.app_private_subnet_cidr
  data_subnet_cidr   = module.network.data_private_subnet_cidr
  siem_collector_cidr = var.siem_collector_cidr
}

module "siem" {
  source      = "./modules/siem"
  environment = var.environment
  vpc_id      = module.network.app_vpc_id
}
