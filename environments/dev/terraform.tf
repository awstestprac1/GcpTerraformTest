module "vpc_id" {
  source = "../../modules/vpc"
}

module "subnet_ids" {
  source = "../../modules/subnets"
  vpcId = module.vpc_id.vpcid
}

module "instance_template" {
  source = "../../modules/InstanceTemplate"
  public_su = module.subnet_ids.public_subnet
  private_su = module.subnet_ids.private_subnet
}

module "instance_group" {
  source = "../../modules/InstanceGroups"
  public_instanceT = module.instance_template.publicit
  private_instanceT = module.instance_template.privateit
}