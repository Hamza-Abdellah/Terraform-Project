variable "project_name" {}
variable "project_name" {
  description = "اسم المشروع اللي بيتحط في التاجز"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR الخاص بالـ VPC"
  type        = string
}

variable "public_subnets_cidrs" {
  description = "قائمة الـ CIDRs الخاصة بالـ public subnets"
  type        = list(string)
}

variable "private_subnets_cidrs" {
  description = "قائمة الـ CIDRs الخاصة بالـ private subnets"
  type        = list(string)
}
