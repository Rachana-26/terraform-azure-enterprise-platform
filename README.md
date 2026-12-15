# Zero-Trust Azure Enterprise Infrastructure Platform (Terraform & OIDC)

Production-grade, modular Infrastructure as Code (IaC) platform provisioning a segmented, zero-trust Microsoft Azure environment (`germanywestcentral`) with automated Checkov security scanning, Entra ID remote state locking, and OIDC-authenticated Azure DevOps CI/CD delivery.

## Architecture Diagram

<img width="1536" height="1024" alt="Azure Zero-Trust Architecture" src="https://github.com/user-attachments/assets/d12b89ad-8538-43a3-818d-ecb26d8183fc" />

## Key Engineering & Security Decisions

- **Zero-Trust Compute & Network Segmentation:** Virtual machines deploy with **no Public IP addresses**, enforce SSH public-key authentication (`disable_password_authentication = true`), enable host-level disk encryption, and isolate workloads across dedicated `web` (`10.0.1.0/24`), `app` (`10.0.2.0/24`), and `db` (`10.0.3.0/24`) subnets.
- **Modern Azure Key Vault & RBAC:** Configured with `rbac_authorization_enabled = true` (eliminating legacy access policies), `purge_protection_enabled = true`, and `public_network_access_enabled = false`, granting least-privilege `Key Vault Secrets User` access to a User-Assigned Managed Identity.
- **Passwordless CI/CD & State Backend (OIDC):** Both the Azure DevOps pipeline (`AzureCLI@2` with Workload Identity Federation) and the Azure Storage remote backend (`use_azuread_auth = true`, `use_oidc = true`) authenticate via short-lived Entra ID tokens—zero static client secrets or storage account keys exist in code or pipeline variables.
- **Shift-Left Security & Gated Production Delivery:** Pull requests trigger `terraform fmt`, `terraform validate`, and `Checkov` static security analysis before publishing an immutable `.tfplan` artifact for manual approval in the `production` environment.
- **GDPR & FinOps Governance:** Deployed in `germanywestcentral` (Frankfurt) with standardized governance tagging (`environment`, `owner`, `managed_by`, `compliance`).

## Repository Structure

```text
├── azure-pipelines.yml       # Two-stage OIDC CI/CD pipeline (Scan/Plan -> Gated Apply)
├── backend.tf                # Partial Entra ID / OIDC remote state configuration
├── main.tf                   # Root orchestration across modular infrastructure layers
├── provider.tf               # AzureRM provider (~> 4.0) configuration
├── environments/
│   ├── dev.tfvars
│   ├── test.tfvars
│   └── prod.tfvars
├── modules/
│   ├── acr/                  # Azure Container Registry
│   ├── alerts/               # Azure Monitor metric alerts
│   ├── backup/               # Recovery Services Vault & VM backup policies
│   ├── compute/              # Hardened Ubuntu 24.04 LTS VMs with Azure Monitor Agent
│   ├── identity/             # User-Assigned Managed Identity
│   ├── monitor/              # Log Analytics Workspace
│   ├── networking/           # Virtual Network & multi-tier subnet segmentation
│   ├── security/             # NSGs, Key Vault (RBAC), and role assignments
│   └── storage/              # Azure Storage Account
└── scripts/
    └── install-docker.sh     # Automated container runtime bootstrap
```
