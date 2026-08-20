data "terraform_remote_state" "hub" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-tfstate-prod-eus"
    storage_account_name = "sttfstateprodeus98"
    container_name       = "tfstate"
    key                  = "landingzone/prod-hub.tfstate"
    use_azuread_auth     = true
  }
}

module "spoke" {
  source = "../../../modules/spoke"

  location            = var.location
  resource_group_name = var.resource_group_name
  vnet_name           = var.vnet_name
  address_space       = var.address_space

  subnets = var.subnets

  hub_vnet_id             = data.terraform_remote_state.hub.outputs.vnet_id
  hub_vnet_name           = data.terraform_remote_state.hub.outputs.vnet_name
  hub_resource_group_name = data.terraform_remote_state.hub.outputs.resource_group_name
  firewall_private_ip     = data.terraform_remote_state.hub.outputs.firewall_private_ip

  tags = var.tags
}
