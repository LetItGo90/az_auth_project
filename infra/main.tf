resource "azurerm_resource_group" "main" {
  name     = "identity-authentication-rg"
  location = var.location
}

import {
  to = azurerm_resource_group.main
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg"
}

import {
  to = azurerm_key_vault.vault
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.KeyVault/vaults/vault-keyrotation2026"
}

import {
  to = azurerm_storage_account.stfuncruntime
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.Storage/storageAccounts/stfuncruntime"
}

import {
  to = azurerm_storage_account.strotationtarget
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.Storage/storageAccounts/strotationtarget"
}
