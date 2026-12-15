variable "vm_name" {
  type        = string
  description = "Name of the virtual machine"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the target resource group"
}

variable "location" {
  type        = string
  description = "Azure region for compute resources"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for the VM network interface"
}

variable "identity_id" {
  type        = string
  description = "Resource ID of the User-Assigned Managed Identity"
}

variable "vm_size" {
  type        = string
  description = "Azure VM SKU size"
  default     = "Standard_B2s"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key for azureuser authentication"
}

variable "custom_data_script" {
  type        = string
  description = "Cloud-init or bash script passed to custom_data"
  default     = "#!/bin/bash\necho 'Initialized'"
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "Log Analytics Workspace ID for monitoring"
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Resource tags for governance and cost tracking"
  default     = {}
}