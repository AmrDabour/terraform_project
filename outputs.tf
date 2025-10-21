# Root outputs.tf - exports outputs from modules

# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

# EC2 Outputs
output "public_instance_1_ip" {
  description = "Public IP of public instance 1"
  value       = module.ec2.public_instance_1_ip
}

output "public_instance_2_ip" {
  description = "Public IP of public instance 2"
  value       = module.ec2.public_instance_2_ip
}

output "private_instance_1_ip" {
  description = "Public IP of private instance 1"
  value       = module.ec2.private_instance_1_ip
}

output "private_instance_2_ip" {
  description = "Public IP of private instance 2"
  value       = module.ec2.private_instance_2_ip
}

# Load Balancer Outputs
output "elb_dns" {
  description = "DNS name of the load balancer"
  value       = module.load_balancer.load_balancer_dns_name
}