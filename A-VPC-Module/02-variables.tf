#VPC Module Variables
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "Invalid VPC CIDR block format."
  }
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
}

#environment variable is used for tagging and naming resources based on the environment (dev, staging, prod)
variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

#Public subnet variables
variable "public_subnet_count" {
  description = "Number of public subnets to create (one per AZ)"
  type        = number
  default     = 2

  validation {
    condition     = var.public_subnet_count >= 1 && var.public_subnet_count <= 3
    error_message = "Public subnet count must be between 1 and 3."
  }
}

#Private subnet variables
variable "private_subnet_count" {
  description = "Number of private subnets to create (one per AZ)"
  type        = number
  default     = 2

  validation {
    condition     = var.private_subnet_count >= 1 && var.private_subnet_count <= 3
    error_message = "Private subnet count must be between 1 and 3."
  }
}

# Ingress Configuration for Security Group
variable "ingress_ports" {
  description = "List of ports to open in the security group inbound rules"
  type        = list(number)
  default     = [80, 22]
}
