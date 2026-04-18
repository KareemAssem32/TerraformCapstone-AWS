output "instance_ids" {
  description = "List of created EC2 instance IDs"
  value       = aws_instance.app[*].id
}

output "instance_private_ips" {
  description = "List of private IP addresses"
  value       = aws_instance.app[*].private_ip
}

output "instance_public_ips" {
  description = "List of public IP addresses"
  value       = aws_instance.app[*].public_ip
}

output "instance_azs" {
  description = "Availability zones of the instances"
  value       = aws_instance.app[*].availability_zone
}