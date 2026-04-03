data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "vault" {
  name                        = "vault-keyrotation2026"
  location                    = azurerm_resource_group.main.location
  resource_group_name         = azurerm_resource_group.main.name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  rbac_authorization_enabled  = true

  sku_name = "standard"

}

resource "azurerm_key_vault_secret" "vaultsecret" {
  name            = "vaultsecret"
  key_vault_id    = azurerm_key_vault.vault.id
  expiration_date = "2026-04-04T23:59:59Z"
  content_type    = "text/plain"
  value           = azurerm_storage_account.strotationtarget.primary_access_key

  depends_on = [time_sleep.wait_for_rbac]
}

output "secret_value" {
  value     = azurerm_key_vault_secret.vaultsecret.value
  sensitive = true
}
