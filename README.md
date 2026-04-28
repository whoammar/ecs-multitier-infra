# Mendhak Project – Terraform Infrastructure (AWS ECS + VPC)

## 📌 Overview

This project provisions a **production-ready AWS infrastructure** using Terraform modules. It includes:

* Custom **VPC setup**
* **Public & Private subnets**
* **NAT Gateway (optional)**
* **Security Groups**
* **ECS Cluster (Fargate)**
* **Application Load Balancer (ALB)**
* Multi-service container deployment (frontend + backend)
* Optional **Auto Scaling**

This project follows **modular, reusable, and industry-standard Terraform practices**.

---

## 🏗️ Architecture

```
                Internet
                    │
            ┌──────────────┐
            │     ALB      │
            └──────┬───────┘
                   │
        ┌──────────┴──────────┐
        │                     │
   Frontend Service     Backend Service
      ( / )                ( /api )
        │                     │
   ECS Fargate Tasks (Private Subnets)
        │
        └── VPC (Custom CIDR)
              ├── Public Subnets
              ├── Private Subnets
              └── NAT Gateway (optional)
```

---

## 📁 Project Structure

```
Terraform Modules Final/
│
├── mendhak-project/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   ├── load-test.js
│   └── README.md
│
├── modules/
│   ├── vpc/
│   └── ecs/
│
└── open-vpn-tunnel/
```

---

## ⚙️ Prerequisites

* Terraform ≥ 1.5
* AWS CLI configured
* IAM permissions for:

  * VPC
  * ECS
  * ALB
  * IAM Roles
  * CloudWatch

---

## 🚀 Usage

### 1️⃣ Initialize Terraform

```bash
terraform init
```

---

### 2️⃣ Configure Variables

Create or update:

```hcl
terraform.tfvars
```

Example:

```hcl
aws_region = "us-east-1"

vpc_name = "my-vpc"
vpc_cidr = "10.0.0.0/16"

public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

azs = ["us-east-1a", "us-east-1b"]

enable_nat_gateway = true
create_eip         = true

assign_public_ip = false

services = {
  frontend = {
    image        = "nginx"
    cpu          = 256
    memory       = 512
    port         = 80
    path         = "/"
  }

  backend = {
    image        = "node:18"
    cpu          = 256
    memory       = 512
    port         = 3000
    path         = "/api"
  }
}

enable_autoscaling = true

autoscaling = {
  min_capacity = 1
  max_capacity = 3
}
```

---

### 3️⃣ Plan Infrastructure

```bash
terraform plan
```

---

### 4️⃣ Apply Infrastructure

```bash
terraform apply
```

---

### 5️⃣ Access Application

After deployment:

* **Frontend:**

  ```
  http://<ALB-DNS>/
  ```

* **Backend:**

  ```
  http://<ALB-DNS>/api
  ```

---

## 🔧 Modules Used

### ✅ VPC Module

* Creates:

  * VPC
  * Subnets (public/private)
  * Internet Gateway
  * NAT Gateway (optional)
  * Security Groups

---

### ✅ ECS Module

* ECS Cluster
* Fargate Services
* ALB with path-based routing
* CloudWatch Logs
* Auto Scaling (optional)

---

## 🔐 Security Best Practices

* No secrets stored in repo
* Use:

  * AWS Secrets Manager
  * SSM Parameter Store
* Restrict Security Group ingress rules
* Use private subnets for containers

---

## 📊 Load Testing

You included:

```
load-test.js
```

Run with:

```bash
k6 run load-test.js
```

---

## 🧹 Cleanup

To destroy infrastructure:

```bash
terraform destroy
```

---

## ❗ Important Notes

* Never commit:

  * `.tfstate` files
  * `.tfvars` (if sensitive)
* Always use remote backend (S3 + DynamoDB) in production

---

## 🔄 Future Improvements

* Add CI/CD (GitHub Actions)
* Use Remote Backend (S3)
* Add WAF for ALB
* Blue/Green deployments
* Monitoring (Prometheus + Grafana)

---

## 👨‍💻 Author

**Muhammad Ammar**

---

## 📄 License

MIT License
