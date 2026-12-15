@'

# Enterprise Multi-Tier Azure Cloud Platform (Terraform + Azure DevOps OIDC)

Modular Infrastructure as Code (IaC) platform provisioning a multi-tier Microsoft Azure environment using **Terraform 1.15.6**, **Azure Blob Storage remote state with Entra ID RBAC**, and a **multi-stage Azure DevOps YAML pipeline** authenticated via **Zero-Trust OpenID Connect (OIDC)** federated credentials.

---

## Architecture & CI/CD Delivery Flow

```mermaid
flowchart LR
    subgraph Dev["Developer & Source Control"]
        GH["GitHub Repository\n(main branch)"]
    end

    subgraph ADO["Azure DevOps CI/CD Pipeline"]
        S1["Stage 1: Init, Validate & Plan\n(fmt, validate, plan -> tfplan)"]
        Gate["Stage 2: ManualValidation@0\n(Production Approval Gate)"]
        S2["Stage 2: Terraform Apply\n(Consumes tfplan artifact)"]
        S3["Stage 3: Parameterized Destroy\n(Optional teardown gate)"]
        S1 --> Gate --> S2
    end

    subgraph Auth["Zero-Trust Identity & State"]
        OIDC["Entra ID Federated Identity\n(OIDC Token Exchange - No Stored Secrets)"]
        State["Azure Storage Account\n(tfstate blob + Entra RBAC)"]
    end

    subgraph Azure["Azure Production Resource Group (centralindia)"]
        Net["Networking Module\n(VNet, Subnets, NSGs)"]
        Comp["Compute Module\n(Linux VMs, NICs, SSH)"]
        Sec["Security Module\n(Azure Key Vault)"]
        ACR["Container Registry\n(Azure ACR)"]
        Mon["Observability Modules\n(Log Analytics + Metric Alerts)"]
    end

    GH -->|Push trigger| S1
    S1 <-->|Federated token| OIDC
    S2 <-->|Federated token| OIDC
    S3 <-->|Federated token| OIDC
    S1 <-->|State lock & read| State
    S2 -->|Provisions| Azure
    S3 -.->|Teardown| Azure

```
