module "prod_ec2" {
    source  ="../modules/compute"
    environment  = module.prod_vpc_1.environment
 amis = {
  us-east-1 = "ami-020cba7c55df1f615"
  us-east-2 = "ami-0d1b5a8c13042c939"
}
 aws_region  =var.aws_region
 key_name  ="SecOps-key"
 public_subnets  =module.prod_vpc_1.public-subnet
 private_subnets  =module.prod_vpc_1.public-subnet
 sg_id  =module.prod_sg_1.sg_id
 vpc_name = module.prod_vpc_1.vpc_name
 
}

