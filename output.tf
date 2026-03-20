# output "ec2_public_ip" {
#   description = "Instance public ip"
#   value       = aws_instance.public_instance[count.index].public_ip
# }

# output "ec2_availability_zone" {
#   description = "Availability zone from instance"
#   value       = aws_instance.public_instance[count.index].availability_zone
# }