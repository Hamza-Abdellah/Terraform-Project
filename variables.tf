variable "project_name" {
  default = "dev-vpc-project"
}

variable "key_name" {
  description = "Name of the key pair to SSH into EC2"
  default     = "my-key"
}

variable "instance_type" {
  default = "t2.micro"
}
