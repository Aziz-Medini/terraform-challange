provider "aws" {
  region = "us-east-1"
}

variable "membre" {
  type    = string
  default = "membre4"
}

module "vpc" {
  source = "../../modules/vpc"
  name   = var.membre
}

module "network" {
  source = "../../modules/network"
  name   = var.membre
  vpc_id = module.vpc.vpc_id
}

module "security" {
  source = "../../modules/security"
  name   = var.membre
  vpc_id = module.vpc.vpc_id
}

module "compute" {
  source    = "../../modules/compute"
  name      = var.membre
  subnet_id = module.network.subnet_id
  sg_id     = module.security.sg_id
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_ip" {
  value = module.compute.public_ip
}
