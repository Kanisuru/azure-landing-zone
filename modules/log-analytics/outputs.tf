output "workspace_id" {
   value = azurerm_log_analytics_workspace.this.id
   description = "Resource ID of the Log Analytics Workspace."
}

output "workspace_customer_id" {
   value = azurerm_log_analytics_workspace.this.workspace_id
   description = "Workspace (customer) ID."
}

output "primary_shared_key" {
   value     = azurerm_log_analytics_workspace.this.primary_shared_key
   sensitive = true
   description = "Primary shared key (sensitive)."
}
