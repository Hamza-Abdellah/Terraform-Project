output "public_ips" {
  value = module.ec2.public_ips
}

output "private_ips" {
  value = module.ec2.private_ips
}
