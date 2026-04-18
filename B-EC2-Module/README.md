# B-EC2-Module

[![Terraform](https://img.shields.io/badge/Terraform-1.14.8+-blue.svg)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Provider-orange.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)

A reusable Terraform module for provisioning AWS EC2 instances with customizable networking, instance types, and security group access. This module is designed to work with a VPC module and makes it easy to deploy compute resources consistently across environments.

## Features

- **EC2 Instance Creation**: Launches one or more EC2 instances using a specified AMI and instance type.
- **Security Group**: Creates a security group with configurable ingress ports and full outbound access.
- **SSH Access**: Supports SSH key pair association for secure instance login.
- **Subnet Selection**: Deploys instances into public or private subnets.
- **Tagging**: Adds environment-aware tags for easy resource identification.
- **Modular Design**: Integrates cleanly with VPC and other Terraform modules.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.14.8
- [AWS CLI](https://aws.amazon.com/cli/) configured with valid credentials
- AWS account permissions to create EC2 instances, security groups, and IAM managed resources

## Usage

1. **Clone or Download the Module**: Include this module in your Terraform project.

2. **Configure Variables**: Update the input variables to match your requirements. See the [Inputs](#inputs) section below.

3. **Initialize Terraform**:
   ```bash
   terraform init

4. **Plan and Apply**:
   ```bash
   terraform plan
   terraform apply
   ```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name_prefix | Prefix for EC2 instance name tags | `string` | n/a | yes |
| environment | Environment name for tagging (dev, staging, prod) | `string` | `"dev"` | no |
| instance_count | Number of EC2 instances to create | `number` | `1` | no |
| instance_type | EC2 instance type | `string` | `"t3.micro"` | no |
| ami_id | AMI ID to use for the EC2 instances | `string` | n/a | yes |
| key_pair_name | Name of the existing EC2 key pair | `string` | n/a | yes |
| subnet_id | Subnet ID where instances will be launched | `string` | n/a | yes |
| vpc_security_group_ids | List of security group IDs assigned to instances | `list(string)` | n/a | yes |
| ingress_ports | List of ports for inbound security group rules | `list(number)` | n/a | yes |
| associate_public_ip_address | Whether to assign a public IP address | `bool` | `true` | no |

## Outputs

To integrate with other modules, consider adding outputs such as:

- `instance_ids`: List of created EC2 instance IDs
- `private_ips`: List of private IP addresses
- `public_ips`: List of public IP addresses
- `security_group_id`: Security group ID created by the module

## Customization

To tailor the module to your needs:

- **Change Instance Type**: Use different instance types for workload requirements.
- **Add More Ports**: Extend `ingress_ports` for application-specific traffic.
- **Use Private Subnets**: Launch instances in private subnets and use a bastion host for SSH.
- **Attach EBS Volumes**: Add extra block devices or volume attachments.
- **Auto Scaling**: Extend the module for Auto Scaling Groups if dynamic scaling is required.

Update `03-spec.auto.tfvars` with your custom values before applying.


## Examples

- **Basic Setup**: Deploy a single `t3.micro` instance for development.
- **Production Ready**: Launch multiple instances behind a load balancer and restrict security group ingress to specific CIDR ranges.

Happy Terraforming! 🚀
```
