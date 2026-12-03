
# NextOps - Infrastructure as Code

## Project Overview

NextOps is an Industrial Predictive Maintenance and AIOps Platform.

This repository manages Azure infrastructure using Terraform.

## Technology Stack

- Microsoft Azure
- Terraform
- Azure App Service
- Azure Database for PostgreSQL
- Azure DevOps
- Git and GitHub

## Architecture

- Resource Group
- Backend App Service (Python / FastAPI)
- Frontend App Service (React / Node.js)
- PostgreSQL Flexible Server
- System Assigned Managed Identity
- PostgreSQL Firewall Rules

## Terraform Folder Structure

```text
infrastructure/
├── environment/
│   ├── dev/
│   └── prod/
│
└── modules/
    ├── resource-group/
    ├── backend-app-service/
    ├── frontend-app-service/
    └── database/
```

## Terraform Modules

| Module | Purpose |
|---|---|
| Resource Group | Creates Azure Resource Groups |
| Backend | Creates Linux App Service for FastAPI |
| Frontend | Creates Linux App Service for React |
| Database | Creates PostgreSQL Flexible Server |

## Terraform Commands

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Security

- System Assigned Managed Identity
- HTTPS enabled
- Restricted PostgreSQL firewall rules
- Sensitive variables excluded from Git

## Environments

- Development
- Production

## Important

Terraform state files and sensitive `.tfvars` files must not be committed to Git.
