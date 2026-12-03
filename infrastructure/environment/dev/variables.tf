variable "subscription_id" {
  type = string
}

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "backend_apps" {
  type = map(object({
    name           = string
    sku_name       = string
    python_version = string
  }))
}

variable "frontend_apps" {
  type = map(object({
    name         = string
    sku_name     = string
    node_version = string
  }))
}

variable "database" {
  type = object({
    server_name            = string
    postgresql_version     = string
    administrator_login    = string
    administrator_password = string
    sku_name               = string
    storage_mb             = number

    firewall_rules = map(object({
      start_ip_address = string
      end_ip_address   = string
    }))
  })
}