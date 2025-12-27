resource "aws_subnet" "private-subnet" {
  #count = 3 #its create three ec2 instance #index 0 1 2
  count             = length(var.private_cird_block)
  vpc_id            = aws_vpc.default.id
  cidr_block        = element(var.private_cird_block, count.index)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name        = "${var.vpc_name}-private-subnet-${count.index}"
    Owner       = local.Owner
    CostCenter  = local.CostCenter
    TeamDl      = local.TeamDl
    environment = "${var.environment}"
  }
}