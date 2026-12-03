variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "server_name" {
  description = "PostgreSQL server name"
  type        = string
}

variable "postgresql_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "16"
}

variable "administrator_login" {
  description = "Database administrator username"
  type        = string
}

variable "administrator_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}

variable "sku_name" {
  description = "PostgreSQL compute SKU"
  type        = string
}

variable "storage_mb" {
  description = "PostgreSQL storage in MB"
  type        = number
  default     = 32768
}

variable "firewall_rules" {
  description = "Allowed client IP ranges"

  type = map(object({
    start_ip_address = string
    end_ip_address   = string
  }))
}