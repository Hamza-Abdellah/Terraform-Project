# Secure Web App with Public Proxy + Private Backend on AWS

This repository contains Terraform configurations that automate the provisioning of a secure, modular, and scalable AWS infrastructure. The setup is designed for deploying web applications using a layered architecture with **public proxies** and **private backends**.

---

## 🌍 Project Summary

This Terraform project builds the following AWS resources automatically:

- 🏗 **VPC** with CIDR block and routing tables
- 🌐 **Two Public Subnets** — host EC2 instances configured as Nginx Reverse Proxies
- 🔒 **Two Private Subnets** — host EC2 instances running web applications (Flask/Node.js)
- 🚪 **Internet Gateway** and **NAT Gateway** for secure external connectivity
- ⚖️ **Application Load Balancers**
  - **Public ALB** → directs traffic to Nginx proxies
  - **Internal ALB** → directs traffic from proxies to backend servers
- 🔧 **Provisioners** (remote-exec, file, local-exec) for automated configuration and file transfer
- 💾 **S3 Remote Backend** for safe and centralized Terraform state management

---

## 🧱 Infrastructure Overview

```
┌───────────────────────────────┐
│          Internet             │
└──────────────┬────────────────┘
               │
               ▼
       ┌────────────────┐
       │ Public ALB     │
       └──────┬─────────┘
              │
┌─────────────┴──────────────┐
│       Public Subnets        │
│ ┌─────────────────────────┐ │
│ │ EC2 Proxy (Nginx #1)    │ │
│ │ EC2 Proxy (Nginx #2)    │ │
│ └─────────────────────────┘ │
└─────────────┬──────────────┘
              │
              ▼
       ┌────────────────┐
       │ Internal ALB   │
       └──────┬─────────┘
              │
┌─────────────┴──────────────┐
│       Private Subnets       │
│ ┌─────────────────────────┐ │
│ │ EC2 Backend (Flask)     │ │
│ │ EC2 Backend (Node.js)   │ │
│ └─────────────────────────┘ │
└─────────────┬──────────────┘
              │
       ┌──────┴────────┐
       │ NAT Gateway    │
       └──────┬────────┘
              │
       ┌──────┴────────┐
       │ Internet GW    │
       └───────────────┘
```

---

## ⚙️ Requirements

Before running this project, ensure you have:

- 🧩 Terraform v1.5 or higher
- ☁️ AWS CLI configured via `aws configure`
- 🔐 Valid AWS credentials with permissions for EC2, VPC, ALB, and S3
- 🗂 An existing S3 bucket (and optional DynamoDB table for state locking)

---

## 🚀 Deployment Steps

### 1️⃣ Initialize Terraform
```bash
terraform init
```

### 2️⃣ Validate configuration
```bash
terraform validate
```

### 3️⃣ Preview infrastructure plan
```bash
terraform plan
```

### 4️⃣ Apply the deployment
```bash
terraform apply -auto-approve
```

### 5️⃣ Tear down the infrastructure
```bash
terraform destroy -auto-approve
```

---

## 🔧 Variable Configuration

Define environment-specific variables inside `terraform.tfvars`:

```hcl
project_name          = "production-app"
vpc_cidr              = "10.0.0.0/16"
public_subnets_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
instance_type         = "t3.micro"
key_name              = "aws-keypair"
region                = "us-east-1"
```

---

## 📤 Outputs

After successful deployment, Terraform will display essential output values:

```
vpc_id             = "vpc-0abc123456789"
public_subnets     = ["subnet-0a1b2c3d", "subnet-0e4f5g6h"]
private_subnets    = ["subnet-0i7j8k9l", "subnet-0m1n2o3p"]
public_ec2_ips     = ["3.91.45.67", "18.212.12.45"]
private_ec2_ips    = ["10.0.3.10", "10.0.4.11"]
public_alb_dns     = "alb-public-xxxxxx.elb.amazonaws.com"
internal_alb_dns   = "alb-internal-xxxxxx.elb.amazonaws.com"
```

---

## 🧰 Provisioners Used

- **remote-exec** → installs Nginx or Apache during provisioning
- **file** → transfers backend application files to private EC2 instances
- **local-exec** → creates `all-ips.txt` with IP information:

```
public-ip1 3.91.45.67
public-ip2 18.212.12.45
```

---

## 🗃 Remote State Configuration

Terraform uses a remote backend stored in an **S3 bucket** for shared state management:

```hcl
terraform {
  backend "s3" {
    bucket = "my-terraform-backend"
    key    = "env/dev/terraform.tfstate"
    region = "us-east-1"
  }
}
```

---

## 🔐 Security Recommendations

- ❌ Never push `.tfstate` or `.tfvars` to version control.
- ✅ Include a `.gitignore` with:

```
.terraform/
*.tfstate
*.tfstate.backup
terraform.tfvars
```

---

## 🧩 Future Improvements

- Implement **Auto Scaling Groups** for backend EC2 instances
- Add **Route53** for DNS management
- Integrate **CloudWatch** for monitoring and alerting
- Automate CI/CD pipelines using **GitHub Actions**

---

## 👨‍💻 Author
**Hamza Abdellah**  
DevOps Engineer | AWS | Terraform | CI/CD  | Docker |K8S
📧 h.abdellah1@yahoo.com
🔗 [GitHub](https://github.com/Hamza-Abdellah) • [LinkedIn](https://www.linkedin.com/in/hamza-abdellah/)
