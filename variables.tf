variable "aws_region" {
  description = "AWS region where the backup resources will be created."
  type        = string
  default     = "eu-central-1"
}

variable "backup_vault_name" {
  description = "Name of the AWS Backup vault."
  type        = string
}

variable "backup_plan_name" {
  description = "Name of the AWS Backup plan."
  type        = string
}

variable "kms_key_arn" {
  description = "KMS key ARN used to encrypt the backup vault."
  type        = string
}

variable "backup_schedule" {
  description = "Backup schedule in cron format."
  type        = string
  default     = "cron(0 5 * * ? *)"
}

variable "backup_retention_days" {
  description = "Number of days to retain backups in the primary vault."
  type        = number
  default     = 30
}

variable "copy_retention_days" {
  description = "Number of days to retain copied backups in the destination vault."
  type        = number
  default     = 90
}

variable "enable_vault_lock" {
  description = "Enable Vault Lock configuration for WORM protection."
  type        = bool
  default     = true
}

variable "vault_lock_min_retention_days" {
  description = "Minimum retention period enforced by Vault Lock."
  type        = number
  default     = 7
}

variable "vault_lock_max_retention_days" {
  description = "Maximum retention period enforced by Vault Lock."
  type        = number
  default     = 365
}

variable "vault_lock_changeable_for_days" {
  description = "Grace period before Vault Lock becomes immutable."
  type        = number
  default     = 3
}

variable "selection_tag_key" {
  description = "Tag key used to select resources for backup."
  type        = string
  default     = "Backup"
}

variable "selection_tag_value" {
  description = "Tag value used to select resources for backup."
  type        = string
  default     = "true"
}

variable "destination_backup_vault_arn" {
  description = "Destination backup vault ARN for cross-region or cross-account copy."
  type        = string
  default     = null
}

variable "tags" {
  description = "Common tags applied to resources."
  type        = map(string)
  default     = {}
}