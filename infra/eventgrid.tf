resource "azurerm_eventgrid_system_topic_event_subscription" "vault" {
  name                 = "vault"
  resource_group_name  = azurerm_resource_group.main.name
  system_topic         = azurerm_eventgrid_system_topic.vault.name
  included_event_types = ["Microsoft.KeyVault.SecretNearExpiry"]
  count                = var.enable_eventgrid_subscription ? 1 : 0

  azure_function_endpoint {
    function_id = "${azurerm_linux_function_app.linux_function_app.id}/functions/KeyRotation"
  }
}

resource "azurerm_eventgrid_system_topic" "vault" {
  name                = "vault"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  source_resource_id  = azurerm_key_vault.vault.id
  topic_type          = "Microsoft.KeyVault.vaults"
}
