resource "azurerm_subscription_policy_assignment" "this" {
  name                 = var.assignment_name
  display_name         = var.display_name
  description          = var.description
  policy_definition_id = var.policy_definition_id
  subscription_id      = var.scope
  enforce              = var.enforcement_mode == "Default"
  location             = var.location
  parameters           = length(var.parameters) > 0 ? jsonencode(var.parameters) : null

  dynamic "identity" {
    for_each = var.identity_type != null ? [1] : []
    content {
      type = var.identity_type
    }
  }
}
