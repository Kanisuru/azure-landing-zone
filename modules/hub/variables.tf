variable "location" {
   type        = string
   description = "Azure region."
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group that will contain the Hub."
}

variable "vnet_name" {
  type        = string
  description = "Name of the Hub virtual network."
}

variable "address_space" {
  type        = list(string)
  description = "CIDR blocks for the Hub VNet."
}

variable "subnets" {
  type = map(object({
    address_prefixes = list(string)
  }))
  description = "Map of subnet name → address prefixes."
}

variable "tags" {
  type    = map(string)
  default = {}
}
