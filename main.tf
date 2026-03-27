data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}


resource "azurerm_cosmosdb_account" "restored" {
  name                = var.restored_account_name
  location            = "malaysiawest"
  resource_group_name = data.azurerm_resource_group.rg.name

  offer_type = "Standard"
  kind       = "GlobalDocumentDB"

  # Required block for CosmosDB account resource
  consistency_policy {
    consistency_level = "Session"
  }

  # Required geo_location block
  geo_location {
    location          = var.location
    failover_priority = 0
  }

  # Required for restore mode to be allowed
  backup {
    type = "Continuous"
  }

  # Restore mode
  create_mode = "Restore"

  restore {
    source_cosmosdb_account_id = var.source_restorable_account_id
    restore_timestamp_in_utc   = var.restore_timestamp_in_utc

    database {
      name             = var.restore_database_name
      collection_names = var.restore_container_names
    }
  }
}
