module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
  public_subnets_cidrs  = var.public_subnets_cidrs
  private_subnets_cidrs = var.private_subnets_cidrs
}

# ===============================
# NAT GATEWAY MODULE
# ===============================
module "nat_gateway" {
  source         = "./modules/nat_gateway"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}

module "ec2" {
  source          = "./modules/ec2"
  vpc_id          = module.vpc.vpc_id
  public_subnets  = module.vpc.public_subnets
  private_subnets = module.vpc.private_subnets
  key_name        = var.key_name
  instance_type   = var.instance_type

}


module "alb" {
  source            = "./modules/alb"
  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnets    = module.vpc.public_subnets
  private_subnets   = module.vpc.private_subnets
  public_instances  = module.ec2.public_instance_ids
  private_instances = module.ec2.private_instance_ids
  alb_sg_id         = module.vpc.alb_sg_id
}
