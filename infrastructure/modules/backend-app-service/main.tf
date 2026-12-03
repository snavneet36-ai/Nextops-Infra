resource "azurerm_service_plan" "backend_plan" {
  for_each = var.backend_apps

  name                = "${each.value.name}-plan"
  resource_group_name = var.resource_group_name
  location            = var.location

  os_type  = "Linux"
  sku_name = each.value.sku_name
}

resource "azurerm_linux_web_app" "backend" {
  for_each = var.backend_apps

  name                = each.value.name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.backend_plan[each.key].id

  https_only = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    application_stack {
      python_version = each.value.python_version
    }
  }

  app_settings = {
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
  }
}