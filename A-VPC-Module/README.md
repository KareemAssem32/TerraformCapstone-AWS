# B-VPC-Module

[![Terraform](https://img.shields.io/badge/Terraform-1.14.8+-blue.svg)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Provider-orange.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)

A reusable Terraform module for provisioning a foundational AWS Virtual Private Cloud (VPC) infrastructure. This module simplifies setting up a secure, scalable network environment in AWS, including subnets, internet gateway, route tables, and security groups. Perfect for developers and DevOps teams looking to quickly deploy VPCs for their applications without reinventing the wheel.

## Features

- **VPC Creation**: Provisions a VPC with a customizable CIDR block.
- **Internet Gateway**: Attaches an IGW for public internet access.
- **Subnets**: Creates public and private subnets across multiple availability zones for high availability.
- **Routing**: Sets up a public route table with default routing to the IGW.
- **Security**: Includes a security group with configurable inbound ports and full outbound access.
- **Modular Design**: Easily integrable with other Terraform modules (e.g., EC2, ALB).
- **Environment Tagging**: Supports tagging for different environments (dev, staging, prod).

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.14.8
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials
- AWS account with permissions to create VPC, subnets, IGW, route tables, and security groups

## Usage

1. **Clone or Download the Module**: Include this module in your Terraform project.

2. **Configure Variables**: Update the input variables to match your requirements. See the [Inputs](#inputs) section below.

3. **Initialize Terraform**:
   ```bash
   terraform init
   ```

4. **Plan and Apply**:
   ```bash
   terraform plan
   terraform apply
   ```


## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| vpc_cidr | The CIDR block for the VPC (e.g., "10.0.0.0/16") | `string` | n/a | yes |
| vpc_name | Name tag for the VPC | `string` | n/a | yes |
| environment | Environment name for tagging (dev, staging, prod) | `string` | `"dev"` | no |
| public_subnet_count | Number of public subnets (1-3, one per AZ) | `number` | `2` | no |
| private_subnet_count | Number of private subnets (1-3, one per AZ) | `number` | `2` | no |
| ingress_ports | List of ports for inbound security group rules | `list(number)` | n/a | yes |

## Outputs

Currently, no outputs are defined. To integrate with other modules, consider adding outputs like:

- `vpc_id`: The ID of the created VPC
- `public_subnet_ids`: List of public subnet IDs
- `private_subnet_ids`: List of private subnet IDs
- `security_group_id`: The ID of the security group

## Customization

To tailor the module to your needs:

- **Adjust Subnet Counts**: Change `public_subnet_count` and `private_subnet_count` based on your AZ requirements.
- **Security Rules**: Modify `ingress_ports` for specific services. For production, restrict CIDR blocks instead of allowing from anywhere.
- **CIDR Planning**: Use `cidrsubnet` functions for custom subnet divisions.
- **Additional Resources**: Extend the module by adding NAT gateways, VPN connections, or peering.

Update `04-spec.auto.tfvars` with your custom values before applying.

## Examples

- **Basic Setup**: Use the default values for a simple dev environment.
- **Production Ready**: Increase subnet counts, add restricted security rules, and integrate with monitoring modules.

Happy Terraforming! 🚀