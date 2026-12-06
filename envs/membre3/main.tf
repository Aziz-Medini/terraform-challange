provider "aws" {
  region = "us-east-1"
}

variable "membre" {
  type    = string
  default = "membre3"
}

module "vpc" {
  source = "../../modules/vpc"
  name   = var.membre
}

output "vpc_id" {
  value = module.vpc.vpc_id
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










# ---------------------------------------------------------------
# À décommenter une fois les modules des membres 2, 3 et 4 mergés
# (et ajouter l'output public_ip) pour déployer la stack complète.
# ---------------------------------------------------------------
# module "network" {
#   source = "../../modules/network"
#   name   = var.membre
#   vpc_id = module.vpc.vpc_id
# }
#
# module "security" {
#   source = "../../modules/security"
#   name   = var.membre
#   vpc_id = module.vpc.vpc_id
# }
#
# module "compute" {
#   source    = "../../modules/compute"
#   name      = var.membre
#   subnet_id = module.network.subnet_id
#   sg_id     = module.security.sg_id
# }
#
# output "public_ip" {
#   value = module.compute.public_ip
# }
