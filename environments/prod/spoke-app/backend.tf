terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-prod-eus"
    storage_account_name = "sttfstateprodeus98"
    container_name       = "tfstate"
    key                  = "landingzone/prod-spoke-app.tfstate"
    use_azuread_auth     = true
  }
}
