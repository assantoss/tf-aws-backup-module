# AWS Backup Governance with Terraform

## Overview

This project was developed as part of a technical assessment focused on AWS Backup and Terraform.

The goal was to design a scalable and compliant backup strategy aligned with enterprise cloud best practices, including encryption, retention policies, cross-region and cross-account replication, and immutable backup protection.

---

## Architecture

![Architecture Diagram](docs/backup-architecture.png)

## Solution Summary

This repository provides a reusable Terraform module to implement a secure and scalable AWS Backup strategy.

The solution includes:

- AWS Backup Vault creation
- KMS encryption for data at rest
- Backup Plan configuration
- Tag-based resource selection
- Backup retention policies
- Cross-region and cross-account copy support
- Vault Lock for WORM (Write Once Read Many) protection

---

## Design Goals

The solution was designed with the following principles:

- **Security by default**
- **Encryption at rest using AWS KMS**
- **Immutable backup protection (Vault Lock)**
- **Scalable resource onboarding via tags**
- **Disaster recovery readiness**
- **Reusable and modular Terraform design**

---

## Architecture Overview

```
Tagged AWS Resources
        ↓
AWS Backup Selection
        ↓
AWS Backup Plan
        ↓
Primary Backup Vault (KMS encrypted)
        ↓
Copy Action
        ↓
Destination Backup Vault (cross-region / cross-account)
```

---

## Tag-Based Selection

Instead of manually selecting resources, this module uses tag-based selection.

### Example

```
Backup = true
```

Any supported AWS resource with this tag will automatically be included in the backup plan.

### Benefits

- Scales easily across environments  
- Reduces manual configuration  
- Supports governance at enterprise level  
- Simplifies onboarding of new resources  

---

## Vault Lock (WORM Protection)

Vault Lock enforces immutability of backup data.

It protects recovery points against:

- Accidental deletion  
- Malicious deletion  
- Ransomware attacks  
- Misconfiguration  

A grace period (`changeable_for_days`) allows validation before the policy becomes fully enforced.

---

## Cross-Region and Cross-Account Strategy

The solution supports backup copy actions using a destination backup vault.

### This enables:

- Disaster recovery across regions  
- Isolation of backups in a separate account  
- Reduced blast radius in case of compromise  

### Important considerations:

- Destination vault must exist beforehand  
- Proper IAM and backup vault policies must allow copy operations  
- KMS permissions must be configured accordingly  

---

## Example Usage

```hcl
module "aws_backup" {
  source = "../../"

  aws_region        = "eu-central-1"
  backup_vault_name = "example-prod-backup-vault"
  backup_plan_name  = "example-prod-backup-plan"

  kms_key_arn = "arn:aws:kms:eu-central-1:123456789012:key/example-key-id"

  backup_schedule       = "cron(0 5 * * ? *)"
  backup_retention_days = 30
  copy_retention_days   = 90

  selection_tag_key   = "Backup"
  selection_tag_value = "true"

  destination_backup_vault_arn = "arn:aws:backup:eu-west-1:123456789012:backup-vault:example-dr-backup-vault"

  tags = {
    Environment = "prod"
    ManagedBy   = "terraform"
    Project     = "aws-backup-governance"
  }
}
```

---

## Design Decisions

### 1. Dedicated Backup Vault

A dedicated vault centralizes recovery points and ensures consistent encryption and access control.

### 2. KMS Encryption

The vault is encrypted using a customer-managed KMS key, providing better control over key lifecycle and compliance.

### 3. Backup Plan

Defines:

- Backup schedule  
- Retention period  
- Target vault  
- Optional replication  

### 4. Dynamic Copy Action

The copy action is conditionally created only when a destination vault is provided.

This allows flexibility between:

- Simple backup setups  
- Advanced disaster recovery scenarios  

### 5. Vault Lock

Provides immutable backup protection and aligns with compliance and security requirements.

### 6. Tag-Based Governance

Ensures:

- Scalability  
- Reduced operational overhead  
- Consistent backup coverage  

---

## Assumptions

- The destination backup vault already exists  
- Cross-account permissions are properly configured  
- The KMS key allows AWS Backup usage  
- Resources are tagged correctly  

---

## Validation

This solution was designed focusing on scalability, security, and compliance. While it is not deployed in a live AWS environment, it follows AWS best practices and can be applied in a real production scenario with minimal adjustments.

```bash
terraform fmt -recursive
terraform init
terraform validate
```

---

## Summary

This project demonstrates how to design a reusable and enterprise-ready AWS Backup strategy using Terraform.

It combines:

- AWS Backup  
- KMS encryption  
- Tag-based selection  
- Retention policies  
- Cross-region / cross-account replication  
- Vault Lock for immutability  

to deliver a secure, scalable, and production-ready backup solution!