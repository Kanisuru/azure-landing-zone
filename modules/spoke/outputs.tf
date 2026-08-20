output "resource_group_name" {
  value = azurerm_resource_group.spoke.name
}

output "vnet_id" {
  value = azurerm_virtual_network.spoke.id
}

output "vnet_name" {
  value = azurerm_virtual_network.spoke.name
}

output "subnet_ids" {
  value = { for k, v in azurerm_subnet.this : k => v.id }
}

output "nsg_ids" {
  value = {
    app     = azurerm_network_security_group.app.id
    db      = azurerm_network_security_group.db.id
    priv_ep = azurerm_network_security_group.priv_ep.id
  }
}
