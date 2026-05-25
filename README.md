
# Infrastructure as Code with Terraform & GCP

Automated cloud infrastructure provisioning using Terraform on Google Cloud Platform (GCP), demonstrating Infrastructure as Code (IaC) best practices with multi-environment support.

## Architecture

```
GCP Project
└── VPC Network (dev-vpc / prod-vpc)
    └── Subnet (10.0.1.0/24 dev / 10.0.2.0/24 prod)
        ├── Firewall Rule: Allow SSH (port 22)
        ├── Firewall Rule: Allow HTTP (ports 80, 8080)
        └── Compute Engine Instance (e2-micro)
            └── Nginx Web Server
```

## Tech Stack

| Tool | Purpose |
|------|---------|
| Terraform | Infrastructure as Code |
| Google Cloud Platform | Cloud Provider |
| GCP Compute Engine | Virtual Machine (equivalent to AWS EC2) |
| GCP VPC | Virtual Private Cloud Networking |
| GCP Firewall Rules | Network Security (equivalent to AWS Security Groups) |
| Nginx | Web Server (installed via startup script) |

## Project Structure

```
terraform-gcp/
├── main.tf           # Core infrastructure resources
├── variables.tf      # Input variable definitions
├── outputs.tf        # Output values (IP, SSH command)
└── terraform.tfvars  # Variable values per environment
```

## Features

- **VPC Network** with custom subnets (no default network)
- **Firewall rules** for SSH and HTTP traffic
- **Compute Engine** instance with Nginx auto-installed via startup script
- **Terraform workspaces** for isolated dev and prod environments
- **Output values** including public IP and SSH command

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install)
- GCP account with billing enabled

## Setup

**1. Authenticate with GCP:**
```bash
gcloud auth login
gcloud auth application-default login
```

**2. Clone and initialise:**
```bash
git clone <your-repo-url>
cd terraform-gcp
terraform init
```

**3. Configure your project:**

Edit `terraform.tfvars` and set your GCP project ID:
```hcl
project_id = "your-gcp-project-id"
```

**4. Deploy:**
```bash
terraform plan
terraform apply
```

## Multi-Environment Usage

```bash
# Create and switch to prod workspace
terraform workspace new prod

# Update terraform.tfvars for prod
# environment = "prod"
# subnet_cidr = "10.0.2.0/24"

terraform plan
terraform apply

# Switch back to dev
terraform workspace select default
```

## Outputs

After applying, Terraform outputs:

| Output | Description |
|--------|-------------|
| `instance_name` | Name of the VM instance |
| `instance_public_ip` | Public IP to access the server |
| `vpc_name` | Name of the VPC network |
| `subnet_name` | Name of the subnet |
| `ssh_command` | Ready-to-use SSH command |

## Important: Destroy When Done

To avoid GCP charges, always destroy resources after use:
```bash
terraform destroy
```

## What I Learned

- Writing Terraform HCL to define cloud infrastructure declaratively
- Managing GCP resources: VPC, subnets, firewall rules, Compute Engine
- Using Terraform workspaces to manage dev/prod environments separately
- Understanding the plan → apply → destroy lifecycle
- Enabling GCP APIs and authenticating Terraform with Application Default Credentials
```

