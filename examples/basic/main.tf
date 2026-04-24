terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"
}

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