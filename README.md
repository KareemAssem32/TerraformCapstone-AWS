# TerraformCapstone-AWS

[![Terraform](https://img.shields.io/badge/Terraform-1.14.8+-blue.svg)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Provider-orange.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)

A comprehensive Terraform project for deploying a complete AWS infrastructure setup, including VPC, EC2 instances, and Application Load Balancer (ALB). This capstone project demonstrates modular Terraform architecture for scalable and secure cloud deployments.

## Project Structure

- **A-VPC-Module**: Reusable Terraform module for provisioning a foundational AWS VPC with subnets, internet gateway, route tables, and security groups.
- **B-EC2-Module**: Reusable Terraform module for provisioning AWS EC2 instances with customizable networking and security.
- **C-ALB-Module**: Reusable Terraform module for provisioning an AWS ALB with security group, target group, and HTTP listener.

## Features

- **Modular Design**: Each component is a separate module for reusability and maintainability.
- **Scalable Infrastructure**: Supports multiple availability zones, public/private subnets, and load balancing.
- **Security**: Includes security groups with configurable ingress rules.
- **Environment Tagging**: Supports tagging for dev, staging, and prod environments.
- **Integration**: Modules are designed to work together seamlessly.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.14.8
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials
- AWS account with permissions to create VPC, EC2, ALB, and related resources

## Usage

1. **Run the VPC module**: Deploy the foundational VPC infrastructure.
2. **Run the EC2 module**: Provision EC2 instances within the VPC.
3. **Run the ALB module**: Set up the Application Load Balancer to distribute traffic to the EC2 instances.

**Warning**: Make sure you include your configuration (e.g., update `spec.auto.tfvars` with project name, environment, and region).

For each module, navigate to its directory, initialize with `terraform init`, plan with `terraform plan`, and apply with `terraform apply`.

## Configuration

Update `07-spec.auto.tfvars` to customize:
- Project name
- Environment designation
- Target AWS region