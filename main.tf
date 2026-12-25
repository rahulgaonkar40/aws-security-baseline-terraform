module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
}

module "s3_audit" {
  source = "./modules/s3_audit"

  project_name = var.project_name
}

module "security_services" {
  source = "./modules/security_services"

  project_name = var.project_name
}
