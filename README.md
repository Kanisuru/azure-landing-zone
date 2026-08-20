> **New to this project?** Start here → [How This Project Works](HOW-IT-WORKS.md)

# Production-Grade Enterprise Azure Landing Zone (IaC)

**Version:** v1.0.0  
**Status:** Production Ready  
**Topology:** Hub-and-Spoke  
**IaC Tool:** Terraform ≥ 1.5  
**Cloud:** Microsoft Azure

This repository deploys a complete, enterprise-ready Azure Landing Zone using modular Terraform.  
It follows Cloud Adoption Framework (CAF) principles and is designed for real production use.

---

## Architecture Overview

                ┌─────────────────────────────────────┐
                │           Hub VNet (10.0.0.0/16)    │
                │  • Azure Firewall (Standard)        │
                │  • Azure Bastion (Standard)         │
                │  • Log Analytics Workspace          │
                │  • Shared Management Subnet         │
                └──────────────┬──────────────────────┘
                               │ VNet Peering
                ┌──────────────▼──────────────────────┐
                │      Spoke VNet (10.1.0.0/16)       │
                │  • snet-app          (Application)  │
                │  • snet-db           (Database)     │
                │  • snet-priv-ep      (Private Endpoints)
                │  • NSGs + Forced Tunneling (UDR)    │
                └─────────────────────────────────────┘

**Key Features**
- Encrypted remote state in Azure Blob Storage with lease locking + Azure AD authentication
- Fully modular design (reusable child modules)
- Hub with Azure Firewall, Bastion and centralized logging
- Spoke with isolated Application / Database / Private Endpoint subnets
- Automated Azure Policy governance (mandatory tags + allowed locations)
- Production naming, tagging and least-privilege ready

---

## Repository Structure

azure-landing-zone/
├── modules/
│   ├── hub/                  # Hub VNet + subnets
│   ├── firewall/             # Azure Firewall + Policy + Public IP
│   ├── bastion/              # Azure Bastion
│   ├── log-analytics/        # Centralized Log Analytics Workspace
│   ├── spoke/                # Reusable Spoke (App / DB / Private Endpoint)
│   └── policy-assignment/    # Generic Azure Policy assignment
├── environments/
│   └── prod/
│       ├── hub/              # Root module – Hub + Governance
│       └── spoke-app/        # Root module – Application Spoke
├── scripts/                  # Optional bootstrap helpers
└── README.md

---

## Prerequisites

- Azure CLI ≥ 2.50
- Terraform ≥ 1.5
- An Azure subscription with Owner rights (only needed for initial bootstrap)
- Authenticated session: `az login`

---

## 1. Bootstrap Remote State (one-time)

```bash
az group create --name rg-tfstate-prod-eus --location eastus
az storage account create \
  --name sttfstateprodeus01 \
  --resource-group rg-tfstate-prod-eus \
  --location eastus \
  --sku Standard_LRS \
  --https-only true \
  --min-tls-version TLS1_2 \
  --allow-blob-public-access false

az storage container create --name tfstate --account-name sttfstateprodeus01 --auth-mode login

# Grant yourself the required data-plane role
az role assignment create \
  --role "Storage Blob Data Contributor" \
  --assignee $(az ad signed-in-user show --query id -o tsv) \
  --scope "/subscriptions/$(az account show --query id -o tsv)/resourceGroups/rg-tfstate-prod-eus/providers/Microsoft.Storage/storageAccounts/sttfstateprodeus01"

2. Deploy the Hub + Governancebash

cd environments/prod/hub
terraform init
terraform plan -out=hub.tfplan
terraform apply hub.tfplan

This creates:Hub VNet + required subnets
Azure Firewall + Firewall Policy
Azure Bastion
Log Analytics Workspace
Four Azure Policy assignments (mandatory tags + allowed locations)

3. Deploy the Application Spokebash

cd ../spoke-app
terraform init
terraform plan -out=spoke.tfplan
terraform apply spoke.tfplan

This creates:Spoke VNet (10.1.0.0/16)
Application, Database and Private Endpoint subnets
NSGs
Route table forcing all traffic through the Hub Firewall
Bidirectional VNet peering

4. Verificationbash

# Policies
az policy assignment list -o table

# Firewall private IP (needed by future spokes)
terraform -chdir=environments/prod/hub output firewall_private_ip

# Peering status
az network vnet peering list -g rg-spoke-app-prod-eus --vnet-name vnet-spoke-app-prod-eus -o table

Remote State KeysEnvironment
State Key
Hub + Governance
landingzone/prod-hub.tfstate
Application Spoke
landingzone/prod-spoke-app.tfstate

All state is encrypted at rest, versioned, soft-deleted (30 days) and protected by blob leases.Mandatory Tags (enforced by policy)Every resource must have:Environment
Owner
CostCenter

Allowed locations: eastus, eastus2Versioning & PromotionChild modules are versioned with Git tags.
Root modules reference specific tags for safe promotion:hcl

module "hub" {
  source = "git::https://github.com/<your-org>/azure-landing-zone.git//modules/hub?ref=v1.0.0"
}

Next Steps / ExtensionsAdditional spokes (simply copy spoke-app and change address space)
Private DNS zones + Private Endpoint DNS integration
Azure DDoS Network Protection Plan
Diagnostic settings → Log Analytics
Custom Policy Initiatives
Azure DevOps / GitHub Actions pipelines

MaintainersPlatform / Cloud Architecture TeamRelease: v1.0.0 – First production release of the Enterprise Landing Zone


