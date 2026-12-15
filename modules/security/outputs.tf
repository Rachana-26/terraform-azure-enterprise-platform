output "nsg_id" {
  value       = azurerm_network_security_group.web_nsg.id
  description = "ID of the web Network Security Group"
}

output "key_vault_id" {
  value       = azurerm_key_vault.kv.id
  description = "ID of the Azure Key Vault"
}