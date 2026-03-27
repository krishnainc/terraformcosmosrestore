variable "subscription_id" {
  type        = string
  description = "Azure subscription id used by the AzureRM provider."
}

variable "location" {
  type        = string
  description = "Azure region for the restored account (e.g., eastus2)."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name to create/host the restored Cosmos account."
}

variable "restored_account_name" {
  type        = string
  description = "Target Cosmos DB account name (lowercase, <=44 chars)."
}

variable "source_restorable_account_id" {
  type        = string
  description = "The restorableDatabaseAccounts resource ID used as restore source."
}

variable "restore_timestamp_in_utc" {
  type        = string
  description = "RFC3339 UTC timestamp string, e.g. 2026-03-26T08:00:00Z"
}

variable "restore_database_name" {
  type        = string
  description = "Database name to restore."
}

variable "restore_container_names" {
  type        = list(string)
  description = "Optional list of container names. Use [] or omit via a different variant."
  default     = []
}
