# AWS Infrastructure Provisioning using Terraform

## 1. Project Overview

This directory contains the Infrastructure as Code (IaC) implementation for the AI-Powered DevOps & AIOps Platform for E-Commerce.

The infrastructure is provisioned and managed using **Terraform** on Amazon Web Services (AWS).

The objective is to build a secure, scalable and reusable cloud infrastructure that will eventually support the deployment of the E-Commerce application.

**Cloud Provider:** AWS  
**Infrastructure as Code:** Terraform  
**AWS Region:** ap-south-1 (Mumbai)  
**Terraform Version:** 1.17.2  
**AWS Provider Version:** 5.100.0

---

## 2. Infrastructure Architecture

The initial infrastructure establishes the AWS networking foundation.

### VPC Configuration

| Component | Configuration |
|---|---|
| VPC CIDR | 10.0.0.0/16 |
| Region | ap-south-1 |
| Availability Zones | ap-south-1a, ap-south-1b |
| Public Subnets | 2 |
| Private Subnets | 2 |
| Internet Gateway | 1 |
| Public Route Tables | 1 |
| Private Route Tables | 1 |
| Security Groups | 4 |

### Network Architecture

```text
                  AWS Cloud
                      |
                 AWS VPC
               10.0.0.0/16
                      |
              Internet Gateway
                      |
                Public Routing
                 /         \
                /           \
       Public Subnet 1   Public Subnet 2
        10.0.1.0/24       10.0.2.0/24
        ap-south-1a       ap-south-1b

                Private Routing
                 /         \
                /           \
      Private Subnet 1   Private Subnet 2
       10.0.11.0/24      10.0.12.0/24
       ap-south-1a       ap-south-1b
```

The public route table contains a default route through the Internet Gateway.

The private route table currently contains only the VPC local route. No NAT Gateway has been provisioned.

---

## 3. VPC and Networking Implementation

The following AWS networking resources have been provisioned using Terraform:

- Custom VPC with CIDR block 10.0.0.0/16.
- Two public subnets across two Availability Zones.
- Two private subnets across two Availability Zones.
- Internet Gateway attached to the VPC.
- Separate public and private route tables.
- Four route table associations connecting the route tables to their respective subnets.

### Subnet Allocation

| Subnet | CIDR Block | Type | Availability Zone |
|---|---|---|---|
| Public Subnet 1 | 10.0.1.0/24 | Public | ap-south-1a |
| Public Subnet 2 | 10.0.2.0/24 | Public | ap-south-1b |
| Private Subnet 1 | 10.0.11.0/24 | Private | ap-south-1a |
| Private Subnet 2 | 10.0.12.0/24 | Private | ap-south-1b |

---

## 4. Security Groups

Four dedicated AWS Security Groups have been created to control network traffic between the planned application components.

| Security Group | Inbound Port | Allowed Source |
|---|---|---|
| ALB Security Group | 80 | 0.0.0.0/0 |
| ALB Security Group | 443 | 0.0.0.0/0 |
| Application Security Group | 8000 | ALB Security Group |
| PostgreSQL Security Group | 5432 | Application Security Group |
| Redis Security Group | 6379 | Application Security Group |

Outbound traffic is currently configured to allow all destinations.

This design uses Security Group references for internal application communication instead of exposing database and cache ports publicly.

**Note:** These Security Groups are provisioned as network foundations. The ALB and application workloads have not yet been deployed.

---

## 5. Terraform State Management

Terraform state keeps track of the infrastructure resources managed by Terraform.

For this project, an Amazon S3 remote backend has been configured to store the main infrastructure state.

### S3 Remote Backend

| Configuration | Value |
|---|---|
| Backend | Amazon S3 |
| AWS Region | ap-south-1 |
| Bucket | aiops-ecommerce-tfstate-897126535448-ap-south-1 |
| State Key | ecommerce/dev/terraform.tfstate |
| Encryption | AES256 |
| Versioning | Enabled |
| State Locking | Native S3 Lockfile |

### S3 Security Configuration

The remote state bucket includes:

- S3 bucket versioning to preserve previous object versions.
- AES256 server-side encryption.
- Block Public Access enabled.
- All four public access block settings enabled.
- Native S3 state locking using Terraform's `use_lockfile = true`.

### Backend Configuration

```hcl
terraform {
  backend "s3" {
    bucket       = "aiops-ecommerce-tfstate-897126535448-ap-south-1"
    key          = "ecommerce/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
```

The S3 bucket is created separately through a bootstrap Terraform configuration because the backend bucket must exist before the main Terraform configuration can use it.

### State Migration

The existing local Terraform state was successfully migrated to the S3 remote backend using:

```bash
terraform init -migrate-state
```

The remote state object was verified in S3 after migration.

---

## 6. Terraform Bootstrap Configuration

A separate `bootstrap/` directory is used to provision the S3 bucket required by the main Terraform backend.

The bootstrap configuration creates:

- S3 bucket.
- Bucket versioning.
- Server-side encryption.
- Public access block.
- Bucket ownership controls.

This separates backend infrastructure provisioning from the main application infrastructure state.

The bootstrap configuration maintains its own local Terraform state.

---

## 7. Terraform Configuration and Best Practices

The infrastructure configuration follows these practices:

- Infrastructure managed through Terraform HCL.
- AWS provider version constraint configured as `~> 5.0`.
- Input variables used for configurable infrastructure values.
- Outputs defined for important infrastructure resource IDs.
- Separate bootstrap configuration for remote state provisioning.
- Terraform state and sensitive variable files excluded through `.gitignore`.
- `.terraform.lock.hcl` retained for consistent provider version selection.
- Remote state stored in Amazon S3.

---

## 8. Terraform Validation and Verification

The following Terraform commands were used during implementation:

### Format Check

```bash
terraform fmt -check -recursive
```

### Configuration Validation

```bash
terraform validate
```

### Infrastructure Plan

```bash
terraform plan
```

### State Inspection

```bash
terraform state list
```

### Remote State Verification

```bash
aws s3 ls s3://aiops-ecommerce-tfstate-897126535448-ap-south-1/ecommerce/dev/
```

### Verification Results

- Terraform configuration validation successful.
- Existing infrastructure successfully matched the Terraform configuration.
- Terraform plan reported: `No changes`.
- S3 remote state object successfully verified.
- Main Terraform state manages 16 AWS resources.

### Current Resource Inventory

| AWS Resource | Quantity |
|---|---:|
| VPC | 1 |
| Subnets | 4 |
| Internet Gateway | 1 |
| Route Tables | 2 |
| Route Table Associations | 4 |
| Security Groups | 4 |
| **Total** | **16** |

---

## 9. Directory Structure

```text
infrastructure/
│
├── providers.tf
├── main.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── .terraform.lock.hcl
│
└── bootstrap/
    ├── providers.tf
    ├── main.tf
    ├── outputs.tf
    └── .terraform.lock.hcl
```

| File | Purpose |
|---|---|
| providers.tf | Terraform and AWS provider configuration, including S3 backend |
| main.tf | AWS networking and Security Group resources |
| variables.tf | Input variable declarations |
| terraform.tfvars | Environment-specific variable values |
| outputs.tf | Important infrastructure outputs |
| bootstrap/ | Separate configuration for S3 backend bucket provisioning |

**Security:** Terraform state files, `.terraform/` directories and `.tfvars` files should not be committed to Git.

---

## 10. Implementation Status

### Completed

- [x] Terraform project initialization.
- [x] AWS provider configuration.
- [x] Custom VPC provisioning.
- [x] Public and private subnet provisioning.
- [x] Internet Gateway configuration.
- [x] Public and private route tables.
- [x] Route table associations.
- [x] Four AWS Security Groups.
- [x] S3 remote backend bucket provisioning.
- [x] S3 versioning and encryption.
- [x] S3 public access protection.
- [x] Native S3 state locking configuration.
- [x] Local-to-remote Terraform state migration.
- [x] Terraform validation and plan verification.

### Upcoming

- [ ] Reusable Terraform modules.
- [ ] Separate Dev and Production environment configurations.
- [ ] IAM roles and policies.
- [ ] Application Load Balancer.
- [ ] AWS ECR integration.
- [ ] AWS EKS infrastructure.
- [ ] Terraform CI/CD automation.

---

## 11. Project Objective

The long-term objective is to integrate this AWS infrastructure with a complete DevOps and AIOps workflow, including container orchestration, GitOps, monitoring, centralized logging and AI-powered incident analysis.

This infrastructure is actively under development. The completed components above represent the current implementation milestone, not a fully deployed production environment.
