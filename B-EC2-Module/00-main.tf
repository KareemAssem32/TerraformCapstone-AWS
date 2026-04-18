terraform {
  required_version = "~> 1.14.8"
}

# EC2 Instance
resource "aws_instance" "app" {
  count = var.instance_count

  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  # Round-robin distribution across subnets using modulo
  subnet_id = var.subnet_ids[count.index % length(var.subnet_ids)]

  vpc_security_group_ids = [var.security_group_id]

  associate_public_ip_address = true

  user_data = file("${path.module}/user_data.sh")

  tags = merge(
    var.common_tags,
    {
      Name = "${var.ec2_name}-${count.index + 1}"
    }
  )

  # Ensure instance is initialized before continuing
  depends_on = [var.security_group_id]
}