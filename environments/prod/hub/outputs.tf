output "resource_group_name" {
  value       = module.hub.resource_group_name
  description = "Name of the Hub resource group."
}

output "vnet_id" {
  value       = module.hub.vnet_id
  description = "Resource ID of the Hub virtual network."
}

output "vnet_name" {
  value       = module.hub.vnet_name
  description = "Name of the Hub virtual network."
}

output "subnet_ids" {
  value       = module.hub.subnet_ids
  description = "Map of subnet name → subnet ID."
}

output "firewall_private_ip" {
  value       = module.firewall.firewall_private_ip
  description = "Private IP of the Azure Firewall (used by Spoke route tables)."
}

output "firewall_public_ip" {
  value       = module.firewall.firewall_public_ip
  description = "Public IP of the Azure Firewall."
}

output "firewall_id" {
  value       = module.firewall.firewall_id
  description = "Resource ID of the Azure Firewall."
}

output "bastion_id" {
  value       = module.bastion.bastion_id
  description = "Resource ID of the Azure Bastion host."
}

output "log_analytics_workspace_id" {
  value       = module.log_analytics.workspace_id
  description = "Resource ID of the centralized Log Analytics Workspace."
}
