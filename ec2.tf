# resource "aws_instance" "public_instance" {
#   count                  = length(var.instances)
#   ami                    = var.ec2_specs.ami #data.aws_ami.ubuntu.id
#   instance_type          = var.ec2_specs.instance_type
#   subnet_id              = aws_subnet.public_subnet.id
#   key_name               = data.aws_key_pair.key_pair_delsameday.key_name
#   vpc_security_group_ids = [aws_security_group.sg_public_instance.id]
#   user_data              = file("./scripts/userdata.sh")

#   tags = {
#     Name = var.instances[count.index]
#   }
# }

resource "aws_instance" "public_instance" {
  for_each               = toset(var.instances)
  ami                    = var.ec2_specs.ami #data.aws_ami.ubuntu.id
  instance_type          = var.ec2_specs.instance_type
  subnet_id              = aws_subnet.public_subnet.id
  key_name               = data.aws_key_pair.key_pair_delsameday.key_name
  vpc_security_group_ids = [aws_security_group.sg_public_instance.id]
  user_data              = file("./scripts/userdata.sh")

  tags = {
    Name = "${each.value}-${local.sufix}"
  }

  # provisioner "remote-exec" {
  #   inline = [ "echo 'Hello world' > ~/saludo.txt" ]
  #   connection {
  #     type = "ssh"
  #     host = self.public_ip
  #     user = "ubuntu"
  #     private_key = var.ssh_private_key
  #   }
  # }
}

resource "aws_instance" "public_instance_monitoring" {
  count                  = (var.enable_monitoring == 1) && (var.is_production) ? 1 : 0
  ami                    = var.ec2_specs.ami #data.aws_ami.ubuntu.id
  instance_type          = var.ec2_specs.instance_type
  subnet_id              = aws_subnet.public_subnet.id
  key_name               = data.aws_key_pair.key_pair_delsameday.key_name
  vpc_security_group_ids = [aws_security_group.sg_public_instance.id]
  user_data              = file("./scripts/userdata.sh")

  tags = {
    Name = "Monitoring-${local.sufix}"
  }
}