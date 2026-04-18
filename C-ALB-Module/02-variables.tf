variable "alb_name" {
  description = "Name of the ALB"
  type        = string
}

variable "alb_type" {
  description = "Load balancer type: 'internet-facing' or 'internal'"
  type        = string
  default     = "internet-facing"

  validation {
    condition     = contains(["internet-facing", "internal"], var.alb_type)
    error_message = "ALB type must be 'internet-facing' or 'internal'."
  }
}

variable "vpc_id" {
  description = "VPC ID for the target group"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets to place the ALB in"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID for ALB (optional - creates its own)"
  type        = string
  default     = ""
}

variable "instance_ids" {
  description = "EC2 instance IDs to register as targets"
  type        = list(string)
}

variable "certificate_arn" {
  description = "ACM certificate ARN for HTTPS (optional)"
  type        = string
  default     = ""
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection on the ALB"
  type        = bool
  default     = false
}
