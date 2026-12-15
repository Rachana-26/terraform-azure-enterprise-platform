variable "environment" {
  type        = string
  description = "Deployment environment name (e.g., dev, test, prod)"
}

variable "location" {
  type        = string
  description = "Azure region for security resources"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the target resource group"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID to associate with the web NSG"
}

variable "key_vault_name" {
  type        = string
  description = "Globally unique name for the Azure Key Vault"
}

variable "identity_principal_id" {
  type        = string
  description = "Principal ID of the User-Assigned Managed Identity granted Key Vault Secrets User role"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags for governance and cost tracking"
  default     = {}
}