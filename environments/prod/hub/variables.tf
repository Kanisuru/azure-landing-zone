variable "location" {
  type        = string
  description = "Azure region for all Hub resources."
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to every resource."
  default     = {}
}
