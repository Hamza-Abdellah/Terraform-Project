variable "project_name" {
  description = "Project Name for resource tagging"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnets" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet IDs"
  type        = list(string)
}

variable "public_instances" {
  description = "List of EC2 instance IDs in public subnets"
  type        = list(string)
}

variable "private_instances" {
  description = "List of EC2 instance IDs in private subnets"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Security Group ID for ALBs"
  type        = string
}
