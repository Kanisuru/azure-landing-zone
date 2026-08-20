variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "firewall_subnet_id" {
  type = string
}

variable "firewall_name" {
  type = string
}

variable "firewall_policy_name" {
  type = string
}

variable "public_ip_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
