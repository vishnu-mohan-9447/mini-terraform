module "network" {
  source = "../modules/network"

  environment   = var.environment
  vpc_cidr      = var.vpc_cidr
  public_subnet = var.public_subnet
  az            = var.az
}

module "compute" {
  source = "../modules/compute"

  environment   = var.environment
  ami           = var.ami
  instance_type = var.instance_type

  subnet_id = module.network.subnet_id
  vpc_id    = module.network.vpc_id
}
