resource "aws_instance" "pubic-server" {
  # count = length(var.public_cird_block)
   count = "${var.environment == "Prod" ? 3 : 1 }"
  ami   = lookup(var.amis, var.aws_region, )

  instance_type               = "t2.micro"
  key_name                    = var.key_name
  subnet_id = element(var.public_subnets, count.index)
  vpc_security_group_ids      = [var.sg_id]
  associate_public_ip_address = true
  tags = {
    Name        = "${var.vpc_name}-Public-server-${count.index}"
    # Owner       = local.Owner
    # CostCenter  = local.CostCenter
    # TeamDl      = local.TeamDl
    environment = "${var.environment}"
  }
 user_data = <<-EOF
  #!/bin/bash -xe
  sudo apt-get update
  sudo apt-get install -y nginx git
  git clone https://github.com/saikiranpi/SecOps-game.git
  sudo rm -rf /var/www/html/index.nginx-debian.html
  sudo cp SecOps-game/index.html /var/www/html/index.html
  echo "<h1>${var.vpc_name}-public-server-${count.index + 1}</h1>" >> /var/www/html/index.html
  sudo systemctl start nginx
  sudo systemctl enable nginx
EOF
}
