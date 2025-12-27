module "dev_ec2" {
    source  ="../modules/compute"
    environment  = module.dev_vpc_1.environment
 amis = {
  us-east-1 = "ami-020cba7c55df1f615"
  us-east-2 = "ami-0d1b5a8c13042c939"
}
 aws_region  =var.aws_region
 instance_type        = "t2.nano"
 key_name  ="SecOps-key"
 iam_instance_profile = module.dev_iam_1.instprofile
 public_subnets  =module.dev_vpc_1.public-subnet
 private_subnets  =module.dev_vpc_1.public-subnet
 sg_id  =module.dev_sg_1.sg_id
 vpc_name = module.dev_vpc_1.vpc_name
   elb_listener         = module.dev_elb_1.elb_listner
  elb_listener_public  = module.dev_elb_1_public.elb_listner
}


module "dev_elb_1" {
  source          = "../modules/elb"
  environment     = module.dev_vpc_1.environment
  nlbname         = "dev-nlb"
  subnets         = module.dev_vpc_1.public_subnets_id
  tgname          = "dev-nlb-tg"
  vpc_id          = module.dev_vpc_1.vpc_id
  private_servers = module.dev_compute_1.private_servers
}

module "dev_elb_1_public" {
  source          = "../modules/elb"
  environment     = module.dev_vpc_1.environment
  nlbname         = "dev-nlb-public"
  subnets         = module.dev_vpc_1.public_subnets_id
  tgname          = "dev-nlb-tg-public"
  vpc_id          = module.dev_vpc_1.vpc_id
  private_servers = module.dev_compute_1.public_servers
}

module "dev_iam_1" {
  source              = "../modules/iam"
  environment         = module.dev_vpc_1.environment
  rolename            = "SaiTMRole"
  instanceprofilename = "SaiTMinstprofile"
}