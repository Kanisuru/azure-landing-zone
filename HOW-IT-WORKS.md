# How This Project Works

## Simple Explanation (for everyone)

Imagine you are building a brand-new, secure city from scratch.

- The **Hub** is the city centre. It has the main police station (Azure Firewall), a secure visitor entrance (Azure Bastion), and the central control room that records everything (Log Analytics).
- The **Spoke** is a residential or business neighbourhood that connects only to the city centre. It has different zones: houses (Application subnet), banks (Database subnet), and special secure lockers (Private Endpoint subnet).
- **Terraform** is the master builder who reads a detailed set of blueprints and builds everything exactly the same way every time.
- The **remote state** is the official city register that records exactly what has already been built, so no one accidentally builds the same thing twice or destroys the wrong building.
- **Azure Policy** is the strict city law that says “every building must have these three labels” and “you can only build in these two districts”.

This repository is the complete set of blueprints + the master builder’s instructions so that anyone can rebuild this exact same secure city (or an identical copy) whenever they want.

---

## Detailed Explanation – Every Folder and File

azure-landing-zone/
├── modules/                     ← Reusable building blocks (the “Lego pieces”)
├── environments/                ← The actual places where we build things
├── scripts/                     ← Helper tools (optional)
├── README.md                    ← Main project overview
└── HOW-IT-WORKS.md              ← This file

### 1. The `modules/` folder  
These are the reusable Lego pieces. Each module is a self-contained mini-project.

#### modules/hub/
Builds the city centre network itself.

- `versions.tf` → Tells Terraform which versions it must use.
- `variables.tf` → The list of questions the module asks (region, name, IP range, tags…).
- `main.tf` → The actual construction instructions (resource group, virtual network, subnets).
- `outputs.tf` → Hands back important information (network ID, subnet IDs) so other modules can use them.

#### modules/firewall/
Builds the police station (Azure Firewall).

- `versions.tf` → Version rules.
- `variables.tf` → Asks for location, names, subnet, tags, etc.
- `main.tf` → Creates the public IP, Firewall Policy, and the Firewall itself.
- `outputs.tf` → Hands back the Firewall’s private IP (the neighbourhoods need this address).

#### modules/bastion/
Builds the secure visitor entrance.

- `versions.tf` → Version rules.
- `variables.tf` → Asks for names, subnet, tags.
- `main.tf` → Creates a public IP and the Bastion host.
- `outputs.tf` → Hands back the Bastion ID and DNS name.

#### modules/log-analytics/
Builds the central control room that records everything.

- `versions.tf` → Version rules.
- `variables.tf` → Asks for name, location, resource group, tags.
- `main.tf` → Creates the Log Analytics Workspace.
- `outputs.tf` → Hands back the workspace ID and keys.

#### modules/spoke/
Builds a complete neighbourhood (the Spoke).

- `versions.tf` → Version rules.
- `variables.tf` → Asks for everything needed (name, IP range, subnets, Hub details, Firewall IP, tags).
- `main.tf` → Creates the network, three subnets, NSGs, route table (forced tunnelling), and VNet peering.
- `outputs.tf` → Hands back the new network ID, subnet IDs, etc.

#### modules/policy-assignment/
Builds one city law (Azure Policy assignment).

- `versions.tf` → Version rules.
- `variables.tf` → Asks for the name of the law, which law to use, parameters, etc.
- `main.tf` → Creates the actual policy assignment.
- `outputs.tf` → Hands back the assignment ID.

### 2. The `environments/` folder  
This is where we actually use the Lego pieces to build the real city.

#### environments/prod/hub/
Master blueprint for the city centre + the laws.

- `backend.tf` → Tells Terraform where to store the official record (remote state).
- `providers.tf` → How to talk to Azure.
- `variables.tf` + `terraform.tfvars` → Questions and answers (location, tags…).
- `main.tf` → Calls the hub, firewall, bastion, log-analytics and policy modules.
- `outputs.tf` → Exposes important values for the Spoke to read.

#### environments/prod/spoke-app/
Master blueprint for one neighbourhood.

- `backend.tf` → Its own separate state file.
- `providers.tf` → Azure connection rules.
- `variables.tf` + `terraform.tfvars` → Neighbourhood-specific values.
- `main.tf` → Reads the Hub’s state, then calls the spoke module.

---

## How everything works together

1. You run `terraform apply` inside `environments/prod/hub`.
2. Terraform builds the city centre and the laws and records everything in remote state.
3. You run `terraform apply` inside `environments/prod/spoke-app`.
4. Terraform reads the Hub’s record, builds the neighbourhood, and connects it to the city centre.
5. Azure Policy continuously enforces the rules from that moment on.

