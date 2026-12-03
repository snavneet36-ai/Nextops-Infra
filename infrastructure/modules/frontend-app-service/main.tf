resource "azurerm_service_plan" "frontend_plan" {
  for_each = var.frontend_apps

  name                = "${each.value.name}-plan"
  resource_group_name = var.resource_group_name
  location            = var.location

  os_type  = "Linux"
  sku_name = each.value.sku_name
}

resource "azurerm_linux_web_app" "frontend" {
  for_each = var.frontend_apps

  name                = each.value.name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.frontend_plan[each.key].id

  https_only = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    application_stack {
      node_version = each.value.node_version
    }
  }

  app_settings = {
    WEBSITE_RUN_FROM_PACKAGE = "1"
  }
}