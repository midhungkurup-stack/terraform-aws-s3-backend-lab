# AWS Modular Terraform Lab: S3 Backend, DynamoDB Locking & Nginx Provisioning

A modular Terraform infrastructure project that provisions an Amazon Linux 2023 EC2 instance on AWS (`ap-south-2`) with automated Nginx installation using `file` and `remote-exec` provisioners, backed by S3 remote state and DynamoDB state locking.

## Key Features Implemented
1. **Remote State & Locking (`backend.tf`):**
   - Configured **AWS S3** (`midhun-tf-state-539839664650`) to store `terraform.tfstate` securely with encryption enabled.
   - Configured **AWS DynamoDB** (`midhun-tf-lock`) to lock state during execution and prevent concurrent modifications.
2. **Modular Configuration (`variables.tf`, `security.tf`, `main.tf`, `outputs.tf`):**
   - Separated variables, security rules, compute resources, and outputs into clean, standalone `.tf` files.
   - Provisioned an AWS Key Pair and a Security Group allowing SSH (Port 22) and HTTP (Port 80) strictly from the administrator's IP CIDR.
3. **Automated Software Provisioning (`setup.sh`):**
   - Used Terraform `file` and `remote-exec` provisioners over SSH to copy `setup.sh` to the EC2 instance, install Nginx, enable the service, and serve the `"Welcome to Nginx"` page.

## Project File Structure
- `backend.tf` - AWS Provider, S3 backend, and DynamoDB lock configuration
- `variables.tf` - Input variables (AWS region, EC2 instance type, allowed IP)
- `security.tf` - EC2 Key Pair and restricted Security Group (Ports 22 & 80)
- `main.tf` - Amazon Linux 2023 AMI lookup, EC2 instance, and provisioners
- `outputs.tf` - Outputs the deployed EC2 Public IP
- `setup.sh` - Shell script to install and start Nginx
- `.gitignore` - Ignores `.terraform` binaries and state files
- `README.md` - Project documentation

## How to Run
1. `terraform init` — Initialize backend and download AWS provider
2. `terraform plan` — Review execution plan
3. `terraform apply -auto-approve` — Provision infrastructure and configure Nginx
4. `terraform destroy -auto-approve` — Clean up resources

## Deployment Verification & Screenshots

### 1. Automated Nginx Web Server Output
![Nginx Output](screenshots/nginx-output.png)

### 2. S3 Remote State Storage
![S3 Remote State](screenshots/s3-state.png)

### 3. DynamoDB State Locking
![DynamoDB Lock](screenshots/dynamodb-lock.png)
