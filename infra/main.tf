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

import {
  to = azurerm_eventgrid_system_topic.vault
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.EventGrid/systemTopics/vault"
}

import {
  to = azurerm_key_vault_secret.vaultsecret
  id = "https://vault-keyrotation2026.vault.azure.net/secrets/vaultsecret/36c17a8cee4b463a81bbc95b47a1a1fa"
}

import {
  to = azurerm_eventgrid_system_topic_event_subscription.vault[0]
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.EventGrid/systemTopics/vault/eventSubscriptions/vault"
}

import {
  to = azurerm_role_assignment.key_vault_administrator
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.KeyVault/vaults/vault-keyrotation2026/providers/Microsoft.Authorization/roleAssignments/3ae43720-6e78-702d-943a-fd6efb891209"
}

import {
  to = azurerm_user_assigned_identity.rotation
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/identity-XdcFUXF9"
}

import {
  to = azurerm_role_assignment.key_vault_secret_officer
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.KeyVault/vaults/vault-keyrotation2026/providers/Microsoft.Authorization/roleAssignments/307fcb38-2b65-f962-4821-8671ab50d442"
}

import {
  to = azurerm_role_assignment.storage_key_operator
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.Storage/storageAccounts/strotationtarget/providers/Microsoft.Authorization/roleAssignments/1551315d-e37c-396d-9243-143449251f2f"
}

import {
  to = azurerm_service_plan.linux_function_app
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.Web/serverFarms/funcapp-XdcFUXF9-plan"
}

import {
  to = azurerm_linux_function_app.linux_function_app
  id = "/subscriptions/fd0adf6a-200d-4cd8-99eb-c9be0c10f5ac/resourceGroups/identity-authentication-rg/providers/Microsoft.Web/sites/funcapp-XdcFUXF9"
}
