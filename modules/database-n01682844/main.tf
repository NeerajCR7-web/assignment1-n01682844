resource "azurerm_postgresql_flexible_server" "postgres" {
  name                   = "${var.prefix}-postgres-ca"
  resource_group_name    = var.resource_group_name
  location               = var.database_location
  version                = "13"
  administrator_login    = var.admin_username
  administrator_password = var.admin_password

  sku_name   = "B_Standard_B1ms"
  storage_mb = 32768

  backup_retention_days        = 7
  geo_redundant_backup_enabled = false

  tags = var.tags
  lifecycle {
    ignore_changes = [
      zone,
      high_availability
    ]
  }
}

resource "azurerm_postgresql_flexible_server_database" "db" {
  name      = "${var.prefix}db"
  server_id = azurerm_postgresql_flexible_server.postgres.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}

