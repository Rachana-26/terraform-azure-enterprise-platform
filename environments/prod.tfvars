resource_group_name = "rg-enterprise-platform-prod"
location            = "centralindia"
environment         = "prod"
key_vault_name      = "kv-ent-plat-prod-rab27"
ssh_public_key      = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFUANh++LJOdevqoI7VAn+7VC0D5ks8ltgzS23NnN4lY rachana@DESKTOP-BTR2RTQ"

tags = {
  environment = "prod"
  owner       = "cloud-platform-team"
  managed_by  = "terraform"
  compliance  = "gdpr-eu"
}