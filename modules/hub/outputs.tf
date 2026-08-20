output "resource_group_name" {
   value = azurerm_resource_group.hub.name
}

output "vnet_id" {
   value = azurerm_virtual_network.hub.id
}

output "vnet_name" {
  value = azurerm_virtual_network.hub.name
}

output "subnet_ids" {
   value = { for k, v in azurerm_subnet.this : k => v.id}
}
