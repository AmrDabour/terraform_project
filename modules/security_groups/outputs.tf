output "ec2_security_group_id" {
  description = "ID of the EC2 security group"
  value       = aws_security_group.ec2.id
}

output "elb_security_group_id" {
  description = "ID of the ELB security group"
  value       = aws_security_group.elb.id
}