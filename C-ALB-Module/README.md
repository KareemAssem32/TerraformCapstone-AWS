`# C-ALB-Module

[![Terraform](https://img.shields.io/badge/Terraform-1.14.8+-blue.svg)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Provider-orange.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)

A reusable Terraform module for provisioning an AWS Application Load Balancer (ALB) with a security group, target group, and HTTP listener. This module attaches EC2 instances to the target group and is designed for simple load balancing setups.

## Features

- **Application Load Balancer**: Creates an ALB (internet-facing or internal) across specified subnets.
- **Security Group**: Provisions a security group allowing HTTP ingress from anywhere and full outbound access.
- **Target Group**: Defines a target group for HTTP traffic on port 80.
- **Target Attachments**: Registers provided EC2 instance IDs as targets.
- **Listener**: Configures an HTTP listener forwarding to the target group.
- **Tagging**: Includes basic name tags for resources.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.14.8
- [AWS CLI](https://aws.amazon.com/cli/) configured with valid credentials
- AWS account permissions to create ALBs, target groups, listeners, security groups, and target group attachments
- A VPC with subnets and EC2 instances

## Usage

1. **Clone or Download the Module**: Include this module in your Terraform project.

2. **Configure Variables**: Update the input variables to match your requirements. See the [Inputs](#inputs) section below.

3. **Initialize Terraform**:
   ```bash
   terraform init

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| alb_name | Name for the ALB and related resources | `string` | n/a | yes |
| alb_type | Type of ALB ('internet-facing' or 'internal') | `string` | `"internet-facing"` | no |
| vpc_id | ID of the VPC where the ALB will be deployed | `string` | n/a | yes |
| subnet_ids | List of subnet IDs for the ALB | `list(string)` | n/a | yes |
| instance_ids | List of EC2 instance IDs to attach as targets | `list(string)` | n/a | yes |

## Outputs

Currently, no outputs are defined. To integrate with other modules, consider adding outputs like:

- `alb_arn`: The ARN of the ALB
- `alb_dns_name`: The DNS name of the ALB
- `target_group_arn`: The ARN of the target group
- `security_group_id`: The ALB security group ID

## Customization

To tailor the module to your needs:

- **Add HTTPS**: Extend with an SSL certificate and HTTPS listener.
- **Health Checks**: Add health check configurations to the target group.
- **Restrict Ingress**: Modify the security group rule to limit CIDR blocks.
- **Multiple Listeners**: Add additional listeners for different protocols or ports.
- **Target Types**: Change target type if using IP addresses instead of instances.

Update `03-spec.auto.tfvars` with your custom values before applying.

## Examples

- **Basic Setup**: Deploy an internet-facing ALB for public web traffic.
- **Internal ALB**: Set `alb_type` to "internal" for private load balancing.

Happy Terraforming! 🚀
