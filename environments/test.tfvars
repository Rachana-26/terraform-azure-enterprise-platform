resource_group_name = "rg-enterprise-platform-prod"
location            = "germanywestcentral"
environment         = "test"
key_vault_name      = "kv-ent-plat-prod-ab26"
ssh_public_key      = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPlaceholderReplaceWithYourPublicKey azureuser@enterprise"

tags = {
  environment = "prod"
  owner       = "cloud-platform-team"
  managed_by  = "terraform"
  compliance  = "gdpr-eu"
}