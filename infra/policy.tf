resource "azurerm_resource_group_policy_assignment" "kv_secret_expiration" {
  name                 = "deny-kv-secrets-no-expiry"
  resource_group_id    = azurerm_resource_group.main.id
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/98728c90-32c7-4049-8429-847dc0f4fe37"
  description          = "Deny Key Vault secrets that do not have an expiration date set"
  enforce              = true
}
