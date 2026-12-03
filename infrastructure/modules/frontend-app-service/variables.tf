variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "frontend_apps" {
  description = "Frontend App Service configurations"

  type = map(object({
    name         = string
    sku_name     = string
    node_version = string
  }))
}