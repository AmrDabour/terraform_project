# Terraform Modular Infrastructure

This Terraform configuration has been restructured into modules for better organization, reusability, and maintainability.

## Module Structure

```
terraform/
├── modules/
│   ├── vpc/                    # VPC and networking resources
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── security_groups/        # Security groups
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── ec2/                    # EC2 instances and key pairs
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── load_balancer/          # Application Load Balancer
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── main.tf                     # Root configuration using modules
├── variables.tf                # Root variables
├── outputs.tf                  # Root outputs
├── provider.tf                 # Provider configuration
├── prod.tfvars                 # Production variables
└── test.tfvars                 # Test variables
```

## Modules Description

### VPC Module (`modules/vpc/`)
- Creates VPC with DNS support
- Creates Internet Gateway
- Creates 2 public and 2 private subnets in different AZs
- Creates route table and associations
- **Outputs**: VPC ID, subnet IDs, Internet Gateway ID

### Security Groups Module (`modules/security_groups/`)
- Creates security group for EC2 instances (SSH, HTTP, ICMP)
- Creates security group for Load Balancer (HTTP)
- **Outputs**: Security group IDs

### EC2 Module (`modules/ec2/`)
- Creates SSH key pair from public key file
- Creates 2 public EC2 instances with nginx user data
- Creates 2 private EC2 instances
- **Outputs**: Instance IDs and public IPs

### Load Balancer Module (`modules/load_balancer/`)
- Creates Application Load Balancer
- Creates target group with health checks
- Creates listener for HTTP traffic
- Attaches public instances to target group
- **Outputs**: Load balancer DNS name and ARNs

## Usage

### Initialize and Plan
```bash
terraform init
terraform plan -var-file="prod.tfvars"
```

### Apply Configuration
```bash
terraform apply -var-file="prod.tfvars"
```

### Destroy Infrastructure
```bash
terraform destroy -var-file="prod.tfvars"
```

## Benefits of Modular Structure

1. **Reusability**: Modules can be reused across different environments
2. **Maintainability**: Easier to update and maintain individual components
3. **Testing**: Each module can be tested independently
4. **Collaboration**: Teams can work on different modules simultaneously
5. **Organization**: Clear separation of concerns

## State Management

- Terraform state is stored in S3 bucket: `terraformamr5312`
- State file key: `terraform.tfstate`
- Region: `us-east-1`

## Variables

All variables are defined in `variables.tf` and can be overridden using `.tfvars` files:
- `prod.tfvars` for production environment
- `test.tfvars` for test environment

## Outputs

The configuration outputs:
- VPC ID
- Instance public IPs
- Load balancer DNS name

Use `terraform output` to view all outputs after deployment.