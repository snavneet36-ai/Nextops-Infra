variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "backend_apps" {
  type = map(object({
    name           = string
    sku_name       = string
    python_version = string
  }))
}