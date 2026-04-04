resource "azurerm_resource_group" "main" {
  name     = "identity-authentication-rg"
  location = var.location
}

import {
  to = azurerm_resource_group.main
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg"
}
