data "aws_ami" "latest" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "public_proxy" {
  count = 2
  ami           = data.aws_ami.latest.id
  instance_type = var.instance_type
  subnet_id     = element(var.public_subnets, count.index)
  key_name      = var.key_name

  provisioner "remote-exec" {
    inline = [
      "sudo yum install -y nginx",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/my-key.pem")
    host        = self.public_ip
  }
}

resource "aws_instance" "private_backend" {
  count = 2
  ami           = data.aws_ami.latest.id
  instance_type = var.instance_type
  subnet_id     = element(var.private_subnets, count.index)
  key_name      = var.key_name

  provisioner "file" {
    source      = "scripts/install_backend.sh"
    destination = "/tmp/install_backend.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/install_backend.sh",
      "sudo /tmp/install_backend.sh"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/my-key.pem")
    host        = self.private_ip
  }
}

resource "null_resource" "print_ips" {
  provisioner "local-exec" {
    command = <<EOT
      echo "public-ip1 ${aws_instance.public_proxy[0].public_ip}" > all-ips.txt
      echo "public-ip2 ${aws_instance.public_proxy[1].public_ip}" >> all-ips.txt
    EOT
  }
}
