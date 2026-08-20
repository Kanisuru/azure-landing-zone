variable "location" {
  type        = string
  description = "Azure region (must match Hub region for peering)."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group that will own the Spoke."
}

variable "vnet_name" {
  type        = string
  description = "Name of the Spoke virtual network."
}

variable "address_space" {
  type        = list(string)
  description = "CIDR blocks for the Spoke VNet."
}

variable "subnets" {
  type = map(object({
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
    delegation = optional(object({
      name = string
      service_delegation = object({
        name    = string
        actions = list(string)
      })
    }), null)
  }))
  description = "Map of subnet name → configuration."
}

variable "hub_vnet_id" {
  type        = string
  description = "Resource ID of the Hub VNet (for peering)."
}

variable "hub_vnet_name" {
  type        = string
  description = "Name of the Hub VNet."
}

variable "hub_resource_group_name" {
  type        = string
  description = "Resource group of the Hub."
}

variable "firewall_private_ip" {
  type        = string
  description = "Private IP of the Azure Firewall (next hop for default route)."
}

variable "tags" {
  type    = map(string)
  default = {}
}
