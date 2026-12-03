module "resource_group" {
  source = "../../modules/resource-group"

  resource_groups = var.resource_groups
}

module "backend_app_service" {
  source = "../../modules/backend-app-service"

  resource_group_name = var.resource_groups["rg1"].name
  location            = var.resource_groups["rg1"].location
  backend_apps        = var.backend_apps

  depends_on = [module.resource_group]
}

module "frontend_app_service" {
  source = "../../modules/frontend-app-service"

  resource_group_name = var.resource_groups["rg1"].name
  location            = var.resource_groups["rg1"].location
  frontend_apps       = var.frontend_apps

  depends_on = [module.resource_group]
}

module "database" {
  source = "../../modules/database"

  resource_group_name    = var.resource_groups["rg1"].name
  location               = var.resource_groups["rg1"].location
  server_name            = var.database.server_name
  postgresql_version     = var.database.postgresql_version
  administrator_login    = var.database.administrator_login
  administrator_password = var.database.administrator_password
  sku_name               = var.database.sku_name
  storage_mb             = var.database.storage_mb
  firewall_rules         = var.database.firewall_rules

  depends_on = [module.resource_group]
}