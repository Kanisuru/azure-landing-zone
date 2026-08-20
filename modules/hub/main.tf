resource "azurerm_resource_group" "hub" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_virtual_network" "hub" {
   name                = var.vnet_name
   location            = var.location
   resource_group_name = azurerm_resource_group.hub.name
   address_space       = var.address_space
   tags                = var.tags
}

resource "azurerm_subnet" "this" {
   for_each = var.subnets

   name                 = each.key
   resource_group_name  = azurerm_resource_group.hub.name
   virtual_network_name = azurerm_virtual_network.hub.name
   address_prefixes     = each.value.address_prefixes
}
