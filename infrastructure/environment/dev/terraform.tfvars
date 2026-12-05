subscription_id = "61888704-f51d-406c-ba6d-42316383a6e3"

resource_groups = {
  rg1 = {
    name     = "nextops-dev-rg"
    location = "Central India"
  }
}

backend_apps = {
  backend1 = {
    name           = "nextops-backend-dev"
    sku_name       = "B1"
    python_version = "3.12"
  }
}

frontend_apps = {
  frontend1 = {
    name         = "nextops-frontend-dev"
    sku_name     = "B1"
    node_version = "22-lts"
  }
}

database = {
  server_name            = "nextops-postgres-dev"
  postgresql_version     = "16"
  administrator_login    = "nextopsadmin"
  administrator_password = "Password123"
  sku_name               = "GP_Standard_D4ds_v5"
  storage_mb             = 32768

  firewall_rules = {
    laptop = {
      start_ip_address = "49.37.9.202"
      end_ip_address   = "49.37.9.202"
    }
  }
}