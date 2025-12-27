module "dev_vpc_1"{
source = "../modules/network"
aws_region = "us-east-1"
vpc_cidr   = "172.18.0.0/16"
vpc_name   = "dev-Vpc"
key_name   = "SecOps-key"
azs        = ["us-east-1a", "us-east-1b", "us-east-1c"]

public_cird_block  = ["172.18.1.0/24", "172.18.2.0/24", "172.18.3.0/24"]
private_cird_block = ["172.18.10.0/24", "172.18.20.0/24", "172.18.30.0/24"]

environment     = "Development"
  natgw_id           = module.dev_natgw_1.natgw_id
}

module "dev_natgw_1" {
  source           = "../modules/nat"
  public_subnet_id = module.dev_vpc_1.public_subnets_id_1
  vpc_name         = module.dev_vpc_1.vpc_name
}

