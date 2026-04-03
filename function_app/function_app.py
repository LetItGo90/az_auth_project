import azure.functions as func
import logging
import os
from azure.identity import ManagedIdentityCredential
from azure.mgmt.storage import StorageManagementClient
from azure.keyvault.secrets import SecretClient
from datetime import datetime, timedelta, timezone


app = func.FunctionApp()

@app.function_name(name="KeyRotation")
@app.event_grid_trigger(arg_name="event")
def key_rotation(event: func.EventGridEvent):
    logging.info("Key rotation function triggered")
    
    if event.event_type != "Microsoft.KeyVault.SecretNearExpiry":
        logging.info(f"Ignoring even type {event.event_type} ")
        return
    
    secret_name = event.subject.split("/")[-1]
    client_id = os.environ.get("MANAGED_IDENTITY_CLIENT_ID")
    credential = ManagedIdentityCredential(client_id=client_id)
    
    subscription_id = os.environ.get("AZURE_SUBSCRIPTION_ID")
    resource_group_name = os.environ.get("RESOURCE_GROUP_NAME")
    storage_account_name = os.environ.get("STORAGE_ACCOUNT_NAME")
    
    storage_client = StorageManagementClient(credential, subscription_id)
    regenerated = storage_client.storage_accounts.regenerate_key(
        resource_group_name,
        storage_account_name,
        {"key_name": "key1"}
    )
    new_key = regenerated.keys[0].value
    vault_url = os.environ.get("KEY_VAULT_URL")
    secret_client = SecretClient(vault_url=vault_url, credential=credential)    
    expiry_date = datetime.now(timezone.utc) + timedelta(days=90)
    secret_client.set_secret(
        secret_name,
        new_key,
        expires_on=expiry_date
    )