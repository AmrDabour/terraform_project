variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "AMRO"
}

variable "vpc_id" {
  description = "VPC ID where load balancer will be created"
  type        = string
}

variable "elb_security_group_id" {
  description = "Security group ID for the load balancer"
  type        = string
}

variable "public_subnet_1_id" {
  description = "ID of public subnet 1"
  type        = string
}

variable "public_subnet_2_id" {
  description = "ID of public subnet 2"
  type        = string
}

variable "public_instance_1_id" {
  description = "ID of public instance 1"
  type        = string
}

variable "public_instance_2_id" {
  description = "ID of public instance 2"
  type        = string
}