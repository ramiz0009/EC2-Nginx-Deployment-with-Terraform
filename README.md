# Terraform EC2 Nginx Ubuntu Deployment

A complete Terraform configuration to provision an **Ubuntu 20.04 LTS** EC2 instance running **Nginx** on AWS, inside the **default VPC** — no custom VPC, subnet, or internet gateway needed.

---

## 📁 File Structure

```
terraform-nginx-ubuntu/
├── main.tf        # Core Terraform resources (provider, AMI lookup, SG, EC2)
├── variables.tf   # Input variables (region, instance type, key pair)
├── outputs.tf     # Outputs: public IP, instance ID, and Nginx URL
└── README.md      # This file
```

---

## 🚀 Prerequisites

| Tool | Version |
|------|---------|
| [Terraform CLI](https://developer.hashicorp.com/terraform/downloads) | ≥ 1.3.0 |
| [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) | any |
| AWS credentials configured | `aws configure` |

Ensure your AWS credentials have permissions for:  
`ec2:*`, `ec2:DescribeImages`, `ec2:DescribeVpcs`

---

## ⚙️ Configuration

You can override defaults by editing `variables.tf` or passing `-var` flags:

| Variable | Default | Description |
|----------|---------|-------------|
| `aws_region` | `us-east-1` | AWS region to deploy into |
| `instance_type` | `t2.micro` | EC2 instance type |
| `key_name` | `""` (none) | Existing EC2 KeyPair name for SSH (optional) |

---

## 🛠️ Steps to Run

### 1. Initialize Terraform
Downloads the AWS provider plugin.
```bash
terraform init
```

### 2. Preview the Plan
Validates configuration and shows what will be created.
```bash
terraform plan
```

### 3. Apply (Deploy)
Provisions all resources on AWS.
```bash
terraform apply
```
Type `yes` when prompted to confirm.

After a successful apply, Terraform prints:
```
Outputs:
  instance_id       = "i-0abc123..."
  instance_public_ip = "54.x.x.x"
  nginx_url          = "http://54.x.x.x"
```

> ⏳ Wait **1–2 minutes** after apply for the `user_data` bootstrap script to install Nginx before visiting the URL.

### 4. Verify
Open the `nginx_url` output value in your browser. You should see:

> **"Welcome to the Terraform-managed Nginx Server on Ubuntu"**

### 5. Destroy (Clean Up)
Removes **all** resources created by this configuration.
```bash
terraform destroy
```
Type `yes` when prompted.

---

## 📖 Resources Created

| Resource | Name | Description |
|----------|------|-------------|
| `aws_security_group` | `nginx-sg` | Allows inbound TCP 22 (SSH) and TCP 80 (HTTP); allows all outbound |
| `aws_instance` | `terraform-nginx-ubuntu` | `t2.micro` Ubuntu 20.04 LTS in the default VPC |

### How it works
1. **AMI lookup** — a `data "aws_ami"` block queries Canonical's official Ubuntu 20.04 LTS AMI for the selected region automatically, so you never hard-code an AMI ID.
2. **Default VPC** — a `data "aws_vpc"` block fetches your account's default VPC; no new network infrastructure is created.
3. **Security Group** — attached to the instance at launch; opens port 22 for SSH and port 80 for HTTP.
4. **user_data** — a bash script that runs once on first boot:
   - Updates the package list
   - Installs and enables Nginx
   - Overwrites `/var/www/html/index.html` with a custom HTML page

---

## 📸 Screenshots

> Add screenshots here after deploying:
> - Terminal output of `terraform apply` showing the `nginx_url` output
 <img width="961" height="840" alt="image" src="https://github.com/user-attachments/assets/cdcf6c84-a59c-4c85-94f8-b5201b454664" />

 <img width="796" height="462" alt="image" src="https://github.com/user-attachments/assets/df9d186f-0b60-4398-b8dd-f41b2d7394fc" />


> - Browser screenshot of the custom Nginx page at "http://3.8.183.49"

<img width="1752" height="873" alt="image" src="https://github.com/user-attachments/assets/c7940d0d-d02c-4867-b73e-7437fee2ab11" />


---

## 🔒 Security Note
The security group in this demo allows SSH from `0.0.0.0/0` (any IP). For production deployments, restrict the SSH CIDR to your own IP address.
