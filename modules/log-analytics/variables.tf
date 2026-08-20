variable "location" {
  type        = string
  description = "Azure region in which the Log Analytics Workspace will be created."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group that will contain the Log Analytics Workspace."
}

variable "workspace_name" {
  type        = string
  description = "Name of the Log Analytics Workspace (must be globally unique)."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the Log Analytics Workspace."
  default     = {}
}
