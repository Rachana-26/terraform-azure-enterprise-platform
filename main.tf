resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "networking" {
  source = "./modules/networking"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
}

module "storage" {
  source = "./modules/storage"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
}

module "identity" {
  source = "./modules/identity"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
}

module "security" {
  source = "./modules/security"

  resource_group_name   = azurerm_resource_group.rg.name
  location              = azurerm_resource_group.rg.location
  environment           = var.environment
  subnet_id             = module.networking.web_subnet_id
  key_vault_name        = var.key_vault_name
  identity_principal_id = module.identity.principal_id
  tags                  = var.tags
}

module "acr" {
  source = "./modules/acr"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
}

module "monitor" {
  source = "./modules/monitor"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
}

module "compute" {
  source = "./modules/compute"

  resource_group_name        = azurerm_resource_group.rg.name
  location                   = azurerm_resource_group.rg.location
  vm_name                    = "${var.environment}-web-vm"
  vm_size                    = "Standard_B2ts_v2"
  ssh_public_key             = var.ssh_public_key
  custom_data_script         = file("${path.root}/scripts/install-docker.sh")
  log_analytics_workspace_id = module.monitor.workspace_id
  subnet_id                  = module.networking.web_subnet_id
  identity_id                = module.identity.identity_id
  tags                       = var.tags
}

module "finance_compute" {
  source = "./modules/compute"

  resource_group_name        = azurerm_resource_group.rg.name
  location                   = azurerm_resource_group.rg.location
  vm_name                    = "${var.environment}-finance-vm"
  vm_size                    = "Standard_B2ts_v2"
  ssh_public_key             = var.ssh_public_key
  custom_data_script         = file("${path.root}/scripts/install-docker.sh")
  log_analytics_workspace_id = module.monitor.workspace_id
  subnet_id                  = module.networking.app_subnet_id
  identity_id                = module.identity.identity_id
  tags                       = merge(var.tags, { workload = "finance" })
}

module "alerts" {
  source = "./modules/alerts"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
  vm_id               = module.compute.vm_id
}

module "backup" {
  source = "./modules/backup"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  environment         = var.environment
  vm_id               = module.compute.vm_id
}