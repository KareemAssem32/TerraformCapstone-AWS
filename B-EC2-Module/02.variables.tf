
variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 1 && var.instance_count <= 10
    error_message = "Instance count must be between 1 and 10."
  }
}

variable "ami_id" {
  description = "AMI ID to use for the instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type (e.g., t2.micro)"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
  default     = "" # Optional - leave empty if no SSH access needed
}

variable "subnet_ids" {
  description = "List of subnet IDs to distribute instances across"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID to attach to the instances"
  type        = string
}

variable "ec2_name" {
  description = "Base name for the EC2 instances (will be suffixed with index)"
  type        = string
  default     = "app-server"
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
    Project   = "Capstone"
  }
}
