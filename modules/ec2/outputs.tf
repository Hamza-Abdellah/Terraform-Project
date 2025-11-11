output "public_ips" { value = aws_instance.public_proxy[*].public_ip }
output "private_ips" { value = aws_instance.private_backend[*].private_ip }
output "public_instance_ids" {
  value = aws_instance.public_proxy[*].id
}

output "private_instance_ids" {
  value = aws_instance.private_backend[*].id
}
