location            = "eastus"
resource_group_name = "rg-spoke-app-prod-eus"
vnet_name           = "vnet-spoke-app-prod-eus"
address_space       = ["10.1.0.0/16"]

subnets = {
  snet-app = {
    address_prefixes  = ["10.1.0.0/22"]
    service_endpoints = ["Microsoft.Storage", "Microsoft.KeyVault"]
  }
  snet-db = {
    address_prefixes  = ["10.1.4.0/22"]
    service_endpoints = ["Microsoft.Sql"]
  }
  snet-priv-ep = {
    address_prefixes = ["10.1.8.0/22"]
  }
}

tags = {
  Environment = "prod"
  Workload    = "application"
  Owner       = "app-team"
  CostCenter  = "12345"
}
