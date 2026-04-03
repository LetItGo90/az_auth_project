
locals {
  function_app_name = "funcapp-${random_string.suffix.result}"
}


resource "azurerm_service_plan" "linux_function_app" {
  name                = "${local.function_app_name}-plan"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  os_type             = "Linux"
  sku_name            = "Y1"
}

resource "azurerm_linux_function_app" "linux_function_app" {
  name                = local.function_app_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  storage_account_name       = azurerm_storage_account.stfuncruntime.name
  storage_account_access_key = azurerm_storage_account.stfuncruntime.primary_access_key
  service_plan_id            = azurerm_service_plan.linux_function_app.id

  app_settings = {
    MANAGED_IDENTITY_CLIENT_ID = azurerm_user_assigned_identity.rotation.client_id
    AZURE_SUBSCRIPTION_ID      = data.azurerm_client_config.current.subscription_id
    RESOURCE_GROUP_NAME        = azurerm_resource_group.main.name
    STORAGE_ACCOUNT_NAME       = azurerm_storage_account.strotationtarget.name
    KEY_VAULT_URL              = azurerm_key_vault.vault.vault_uri
  }

  identity {
    type = "UserAssigned"
    identity_ids = [
      azurerm_user_assigned_identity.rotation.id
    ]
  }

  site_config {
    application_stack {
      python_version = "3.11"
    }
  }
}
