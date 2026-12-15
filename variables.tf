variable "resource_group_name" {
  type        = string
  description = "Name of the primary Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region (e.g., germanywestcentral)"
}

variable "environment" {
  type        = string
  description = "Deployment environment (dev, test, prod)"
}

variable "key_vault_name" {
  type        = string
  description = "Globally unique name for the Azure Key Vault"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key for Linux VM authentication"
}

variable "tags" {
  type        = map(string)
  description = "Governance tags applied across resources"
  default     = {}
}