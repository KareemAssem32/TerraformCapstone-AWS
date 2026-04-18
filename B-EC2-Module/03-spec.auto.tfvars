instance_count = 2

ami_id = "ami-098e39bafa7e7303d"

instance_type = "t3.micro"

key_name = "vockey"

subnet_ids = [
  "subnet-0904c6af234705f24",
  "subnet-08c2ece3c604ec715"
]

security_group_id = "sg-0cdbf33e43e8ae4e0"

ec2_name = "nginx-server"

common_tags = {
  ManagedBy = "Terraform"
  Project   = "Capstone"
}