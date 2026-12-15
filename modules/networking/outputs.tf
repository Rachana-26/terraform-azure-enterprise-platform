output "vnet_id" {
  value       = azurerm_virtual_network.vnet.id
  description = "ID of the Virtual Network"
}

output "web_subnet_id" {
  value       = azurerm_subnet.web.id
  description = "ID of the Web Subnet"
}

output "app_subnet_id" {
  value       = azurerm_subnet.app.id
  description = "ID of the App Subnet"
}

output "db_subnet_id" {
  value       = azurerm_subnet.db.id
  description = "ID of the Database Subnet"
}