$readmeContent = @'

# Enterprise Multi-Tier Azure Cloud Platform (Terraform + Azure DevOps OIDC)

A modular, production-patterned Infrastructure as Code (IaC) platform that provisions and governs a multi-tier Microsoft Azure environment using **Terraform 1.15.6**, **Azure Blob Storage remote state with Microsoft Entra ID RBAC**, and a **multi-stage Azure DevOps YAML CI/CD pipeline** authenticated via **Zero-Trust OpenID Connect (OIDC)** federated credentials.

---

## Project Overview & Problem Statement

Manual cloud provisioning and CI/CD pipelines relying on long-lived Service Principal client secrets introduce configuration drift, secret rotation overhead, and credential leakage risk. This project solves those challenges by implementing:

1. **Zero-Trust Secretless Authentication:** Federated Workload Identity (`OIDC`) between Azure DevOps and Microsoft Entra ID—eliminating stored client secrets or certificates.
2. **Modular Multi-Tier Architecture:** Six composable Terraform modules (`network`, `compute`, `security`, `acr`, `monitor`, `alerts`) orchestrated cleanly through root inputs and cross-module outputs.
3. **Governed Delivery Lifecycle:** Automated formatting, validation, and plan artifact generation followed by a mandatory human approval gate (`ManualValidation@0`) before production apply, plus an on-demand gated teardown stage for cost control.

---

## End-to-End Architecture & CI/CD Delivery Flow

```mermaid
flowchart LR
    subgraph Dev["Developer & Source Control"]
        GH["GitHub Repository\n(main branch)"]
    end

    subgraph ADO["Azure DevOps CI/CD Pipeline"]
        S1["Stage 1: Init, Validate & Plan\n(fmt, validate, plan -> tfplan)"]
        Gate["Stage 2: ManualValidation@0\n(Production Approval Gate)"]
        S2["Stage 2: Terraform Apply\n(Consumes immutable tfplan)"]
        S3["Stage 3: Parameterized Destroy\n(Optional teardown gate)"]
        S1 --> Gate --> S2
    end

    subgraph Auth["Zero-Trust Identity & Remote State"]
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

git add README.md
git commit -m "docs: expand README with module specs, security architecture, and troubleshooting"
git push origin main
