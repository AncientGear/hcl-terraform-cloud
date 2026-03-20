virginia_cidr = "10.10.0.0/16"
# public_subnet  = "10.10.0.0/24"
# private_subnet = "10.10.1.0/24"
subnets = ["10.10.0.0/24", "10.10.1.0/24"]

tags = {
  project     = "cerberus"
  region = "us-east-1"
  environment = "dev"
  owner       = "saul-tzakum"
  cloud       = "AWS"
  IAC         = "Terraform"
  IAC_VERSION = "1.12.2"
}

ingress_cidr = "0.0.0.0/0"

ec2_specs = {
  "ami"           = "ami-0b6c6ebed2801a5cb"
  "instance_type" = "t2.micro"
}

# enable_monitoring = true
enable_monitoring = 1
is_production = false

# from_port         = 22
#   ip_protocol       = "tcp"
#   to_port           = 22
sg_rules_public_instance = [{
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
  ingress_cidr = "0.0.0.0/0"
}, {
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
  ingress_cidr = "0.0.0.0/0"
}]