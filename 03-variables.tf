variable "aws_region" {
  description = "AWS region for resources"
  type        = string

  validation {
    condition     = var.aws_region != ""
    error_message = "The aws_region variable must be provided and cannot be empty."
  }
}

variable "project_name" {
  description = "Project name"
  type        = string

  validation {
    condition     = var.project_name != ""
    error_message = "The project_name variable must be provided and cannot be empty."
  }
}