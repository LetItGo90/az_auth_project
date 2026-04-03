resource "azurerm_user_assigned_identity" "rotation" {
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  name                = "identity-${random_string.suffix.result}"
}

resource "azurerm_role_assignment" "key_vault_secret_officer" {
  scope                = azurerm_key_vault.vault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = azurerm_user_assigned_identity.rotation.principal_id
}

resource "azurerm_role_assignment" "storage_key_operator" {
  scope                = azurerm_storage_account.strotationtarget.id
  role_definition_name = "Storage Account Key Operator Service Role"
  principal_id         = azurerm_user_assigned_identity.rotation.principal_id
}

resource "azurerm_role_assignment" "key_vault_administrator" {
  scope                = azurerm_key_vault.vault.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
}


resource "random_string" "suffix" {
  length  = 8
  special = false
}

resource "time_sleep" "wait_for_rbac" {
  depends_on      = [azurerm_role_assignment.key_vault_administrator]
  create_duration = "60s"
}
