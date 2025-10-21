output "public_instance_1_id" {
  description = "ID of public instance 1"
  value       = aws_instance.public_1.id
}

output "public_instance_1_ip" {
  description = "Public IP of public instance 1"
  value       = aws_instance.public_1.public_ip
}

output "public_instance_2_id" {
  description = "ID of public instance 2"
  value       = aws_instance.public_2.id
}

output "public_instance_2_ip" {
  description = "Public IP of public instance 2"
  value       = aws_instance.public_2.public_ip
}

output "private_instance_1_id" {
  description = "ID of private instance 1"
  value       = aws_instance.private_1.id
}

output "private_instance_1_ip" {
  description = "Public IP of private instance 1"
  value       = aws_instance.private_1.public_ip
}

output "private_instance_2_id" {
  description = "ID of private instance 2"
  value       = aws_instance.private_2.id
}

output "private_instance_2_ip" {
  description = "Public IP of private instance 2"
  value       = aws_instance.private_2.public_ip
}

output "key_pair_name" {
  description = "Name of the key pair"
  value       = aws_key_pair.main.key_name
}