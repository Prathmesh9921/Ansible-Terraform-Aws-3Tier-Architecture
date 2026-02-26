# 🚀 AWS 3-Tier Architecture using Terraform & Ansible

This project demonstrates a production-style **3-Tier Architecture** deployed on AWS using:

- 🏗 Terraform (Infrastructure as Code)
- ⚙ Ansible (Configuration Management)
- ☁ AWS EC2, VPC, NAT Gateway
- 🌐 Nginx Reverse Proxy
- 🐘 PHP Application Server
- 🛢 MariaDB Database Server

---

## 📌 Architecture Overview
            Internet
                |
          Public Subnet
                |
          Nginx Proxy Server
                |
         Private Subnet (App)
                |
        Nginx + PHP-FPM Server
                |
         Private Subnet (DB)
                |
            MariaDB Server
            
            
---

## 🏗 Infrastructure Created using Terraform

- Custom VPC
- Public Subnet (Proxy Server)
- Private Subnet (Application Server)
- Private Subnet (Database Server)
- Internet Gateway
- NAT Gateway
- Route Tables
- Security Groups
- 3 EC2 Instances

---

## ⚙ Configuration Managed using Ansible

### 1️⃣ Database Server
- Install MariaDB
- Enable & Start Service

### 2️⃣ Application Server
- Install Nginx
- Install PHP & PHP-FPM
- Configure PHP
- Create info.php test file

### 3️⃣ Reverse Proxy Server
- Install Nginx
- Configure Reverse Proxy
- Forward traffic to Application Server

---

## 🛠 Technologies Used

- AWS EC2
- AWS VPC
- Terraform
- Ansible
- Nginx
- PHP
- MariaDB
- Linux (Amazon Linux)

---

## 🚀 Deployment Steps
### Step 1: Initialize Terraform

```bash
terraform init
terraform plan
terraform apply
```

### Step 2: Configure Ansible Inventory
```
Update inventory file with private IPs of created EC2 instances.
```

### Step 4: Run Ansible Playbook

```
ansible-playbook -i inventory playbook.yml
```

## Security Considerations

- Proxy Server in Public Subnet

- Application & DB in Private Subnets

- NAT Gateway for outbound internet access

- Security Groups restrict traffic flow

- No direct public access to DB server

## Project Highlights

✔ Infrastructure as Code

✔ Configuration as Code

✔ Proper Network Segmentation

✔ Reverse Proxy Setup

✔ Secure 3-Tier Architecture

✔ Production-Ready Structure

## Expected Output

```
http://<Proxy-Public-IP>/info.php
```