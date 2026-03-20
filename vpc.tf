
resource "aws_vpc" "vpc_virginia" {
  cidr_block       = var.virginia_cidr
  instance_tenancy = "default"

  tags = {
    Name = "vpc-virginia-${local.sufix}"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.vpc_virginia.id
  cidr_block              = var.subnets[0]
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "public-subnet-${local.sufix}"
  }
}

resource "aws_subnet" "private_subnet_virginia" {
  vpc_id            = aws_vpc.vpc_virginia.id
  cidr_block        = var.subnets[1]
  availability_zone = "us-east-1a"
  tags = {
    Name = "private-subnet-${local.sufix}"
  }

  depends_on = [aws_subnet.public_subnet]
}

resource "aws_internet_gateway" "igw_virginia" {
  vpc_id = aws_vpc.vpc_virginia.id

  tags = {
    Name = "igw-virginia-${local.sufix}"
  }
}

resource "aws_route_table" "public_crt" {
  vpc_id = aws_vpc.vpc_virginia.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_virginia.id
  }

  tags = {
    Name = "Public Route CRT-${local.sufix}"
  }
}

resource "aws_route_table_association" "crta_public_subnet" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_crt.id
}

resource "aws_security_group" "sg_public_instance" {
  name        = "Public Instance SG"
  description = "Allow TLS inbound ssh traffic and all outbound traffic"
  vpc_id      = aws_vpc.vpc_virginia.id

  tags = {
    Name = "Public Instance SG-${local.sufix}"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  for_each = { for idx, rule in var.sg_rules_public_instance : "${idx}" => rule }
  security_group_id = aws_security_group.sg_public_instance.id
  cidr_ipv4         = each.value.ingress_cidr
  from_port         = each.value.from_port
  ip_protocol       = each.value.ip_protocol
  to_port           = each.value.to_port
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.sg_public_instance.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

module "mybucket" {
  source = "./modules/s3"
  bucket_name = "${local.s3_sufix}-bucket-12345678"
  tags = {
    Name = "${local.s3_sufix}-bucket-12345678"
  }
}

output "s3_arn" {
  value = module.mybucket.arn
}

# module "terraform_state_backend" {
#   source = "cloudposse/tfstate-backend/aws"
#   # Cloud Posse recommends pinning every module to a specific version
#   version     = "1.8.0"
#   namespace  = "terraform-state-backend"
#   stage      = "test"
#   name       = "${random_string.sufix-s3.id}-state"
#   attributes = ["state"]

#   terraform_backend_config_file_path = "."
#   terraform_backend_config_file_name = "backend.tf"
#   force_destroy                      = false
# }