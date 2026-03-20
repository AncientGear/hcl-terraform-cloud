
variable "virginia_cidr" {
  description = "CIDR of virginia VPC"
  type        = string
  sensitive   = false
}

# variable "public_subnet" {
#   description = "CIDR public subnet"
#   type        = string
# }

# variable "private_subnet" {
#   description = "CIDR private subnet"
#   type        = string
# }

variable "subnets" {
  description = "List of subnets"
  type        = list(string)
}

variable "tags" {
  description = "project tags"
  type        = map(string)
}

variable "ingress_cidr" {
  description = "CIDR for ingress traffic"
  type        = string
}

variable "ec2_specs" {
  description = "Instance params"
  type        = map(string)
}

variable "instances" {
  description = "Instances name"
  type        = list(string)
  default     = ["Apache"]
  # default     = {
  #     Apache = "Apache"
  #     MySQL  = "MySQL"
  #     Nginx  = "Nginx"
  #   }
}

variable "word" {
  type        = string
  description = "Variable for test functions with strings in console"
  default     = "ami-123,AMI-AAV,ami-12f,ami-123"
}

variable "words" {
  type    = list(string)
  default = ["hello", "world", "from", "terraform"]
}

variable "environments" {
  type = map(string)
  default = {
    "prod" = "10.10.0.0/16"
    "dev"  = "172.16.0.0/16"
  }
}

variable "enable_monitoring" {
  description = "Enable monitoring server"
  type        = number
}

variable "is_production" {
  description = "Determinate if is prod"
  type = bool
}

variable "sg_rules_public_instance" {
  description = "List of all rules in SG for public instance"
  type = list(map(string))
}

variable "access_key" {
  description = "AWS access key"
}

variable "secret_key" {
  description = "AWS secret key"
}

variable "ssh_private_key" {
  description = "SSH private key for accessing instances"
}