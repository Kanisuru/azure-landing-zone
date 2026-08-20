output "assignment_id" {
  value       = azurerm_subscription_policy_assignment.this.id
  description = "Resource ID of the policy assignment."
}

output "assignment_principal_id" {
  value       = try(azurerm_subscription_policy_assignment.this.identity[0].principal_id, null)
  description = "Principal ID of the Managed Identity (if created)."
}
