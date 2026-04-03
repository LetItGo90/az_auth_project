resource "azurerm_resource_group" "main" {
  name     = "identity-authentication-rg"
  location = var.location
}

