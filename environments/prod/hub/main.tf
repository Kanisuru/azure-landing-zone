module "hub" {
   source = "../../../modules/hub"

   location = var.location
   resource_group_name = "rg-hub-prod-eus"
   vnet_name           = "vnet-hub-prod-eus"
   address_space       = ["10.0.0.0/16"]
   subnets = {
       AzureFirewallSubnet = {
         address_prefixes = ["10.0.0.0/26"]
       }
       AzureBastionSubnet = {
         address_prefixes = ["10.0.1.0/26"]
       }
       AzureFirewallManagementSubnet = {
         address_prefixes = ["10.0.2.0/26"]
       }
       snet-mgmt = {
         address_prefixes = ["10.0.3.0/24"]
       }
   }
   tags = var.tags
}

module "firewall" {
  source = "../../../modules/firewall"

  location             = var.location
  resource_group_name  = module.hub.resource_group_name
  vnet_name            = module.hub.vnet_name
  firewall_subnet_id   = module.hub.subnet_ids["AzureFirewallSubnet"]
  firewall_name        = "afw-hub-prod-eus"
  firewall_policy_name = "afwp-hub-prod-eus"
  public_ip_name       = "pip-afw-hub-prod-eus"
  tags                 = var.tags
}

module "bastion" {
  source = "../../../modules/bastion"

  location            = var.location
  resource_group_name = module.hub.resource_group_name
  bastion_subnet_id   = module.hub.subnet_ids["AzureBastionSubnet"]
  bastion_name        = "bas-hub-prod-eus"
  public_ip_name      = "pip-bas-hub-prod-eus"
  tags                = var.tags
}

module "log_analytics" {
  source = "../../../modules/log-analytics"

  location            = var.location
  resource_group_name = module.hub.resource_group_name
  workspace_name      = "log-hub-prod-eus"
  tags                = var.tags
}

# ------------------------------------------------------------
# Governance – mandatory tags
# ------------------------------------------------------------
data "azurerm_subscription" "current" {}

module "policy_require_environment_tag" {
  source = "../../../modules/policy-assignment"

  assignment_name      = "require-tag-environment"
  display_name         = "Require tag Environment on every resource"
  description          = "Denies any resource that does not carry the Environment tag."
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99"  
  scope                = data.azurerm_subscription.current.id
  parameters = {
    tagName = {
      value = "Environment"
    }
  }
  location = var.location
}

module "policy_require_owner_tag" {
  source = "../../../modules/policy-assignment"

  assignment_name      = "require-tag-owner"
  display_name         = "Require tag Owner on every resource"
  description          = "Denies any resource that does not carry the Owner tag."
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99"
  scope                = data.azurerm_subscription.current.id
  parameters = {
    tagName = {
      value = "Owner"
    }
  }
  location = var.location
}

module "policy_require_costcenter_tag" {
  source = "../../../modules/policy-assignment"

  assignment_name      = "require-tag-costcenter"
  display_name         = "Require tag CostCenter on every resource"
  description          = "Denies any resource that does not carry the CostCenter tag."
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99"
  scope                = data.azurerm_subscription.current.id
  parameters = {
    tagName = {
      value = "CostCenter"
    }
  }
  location = var.location
}

# ------------------------------------------------------------
# Governance – allowed locations
# ------------------------------------------------------------
module "policy_allowed_locations" {
  source = "../../../modules/policy-assignment"

  assignment_name      = "allowed-locations"
  display_name         = "Allowed locations for all resources"
  description          = "Denies resources created outside the approved regions eastus and eastus2."
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c"
  scope                = data.azurerm_subscription.current.id
  parameters = {
    listOfAllowedLocations = {
      value = ["eastus", "eastus2"]
    }
  }
  location = var.location
}
