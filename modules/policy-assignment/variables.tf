variable "assignment_name" {
  type        = string
  description = "Name of the policy assignment (must be unique at the scope)."
}

variable "display_name" {
  type        = string
  description = "Human-readable name shown in the Azure Portal."
}

variable "description" {
  type        = string
  description = "Longer explanation of why the policy exists."
}

variable "policy_definition_id" {
  type        = string
  description = "Resource ID of the Policy Definition or Initiative."
}

variable "scope" {
  type        = string
  description = "Scope at which the policy is assigned (subscription ID)."
}

variable "parameters" {
  type        = map(any)
  description = "Parameter values required by the policy definition."
  default     = {}
}

variable "enforcement_mode" {
  type        = string
  description = "Default or DoNotEnforce."
  default     = "Default"
}

variable "location" {
  type        = string
  description = "Location for the assignment identity (required when using a Managed Identity)."
  default     = "eastus"
}

variable "identity_type" {
  type        = string
  description = "SystemAssigned or UserAssigned. Required for DeployIfNotExists / Modify effects."
  default     = null
}
