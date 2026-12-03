# Network Architecture

## Overview

The development environment uses one Azure Virtual Network:

- VNet: vnet-mkt-dev-ne-001
- Address space: 10.20.0.0/16
- Region: North Europe

## Subnets

| Subnet                  | CIDR          | Purpose                                                           |
| ----------------------- | ------------- | ----------------------------------------------------------------- |
| Frontend integration    | 10.20.1.0/24  | Outbound VNet connectivity for frontend App Service               |
| Backend integration     | 10.20.2.0/24  | Outbound VNet connectivity for backend App Service                |
| SQL Private Endpoint    | 10.20.10.0/24 | Private connectivity to Azure SQL                                 |
| Other Private Endpoints | 10.20.20.0/24 | Private connectivity to backend API, Storage, Key Vault and Redis |

The App Service integration subnets are delegated to
Microsoft.Web/serverFarms.

Azure SQL Database is a PaaS service and is not deployed inside
the VNet. When its Private Endpoint is created, it will receive
a private IP address from the SQL Private Endpoint subnet.

## Network Security

Each subnet has its own associated Network Security Group. The
NSGs currently have no custom security rules.

Private Endpoint network policies are enabled on both Private
Endpoint subnets so NSG rules can filter traffic to those endpoints.

The current Terraform configuration creates the VNet, subnets, and
NSGs. It does not yet create Private Endpoint resources or custom
NSG rules.

## Intended traffic

These are intended traffic flows; they depend on Private Endpoints
and the required NSG rules being configured.

- End users -> Frontend: HTTPS
- Frontend -> Backend API: HTTPS through its Private Endpoint
- Backend -> SQL: TCP 1433 through its Private Endpoint
- Backend -> Redis: Redis TLS port through its Private Endpoint
- Backend -> Storage and Key Vault: HTTPS through their Private Endpoints

The Levi9 VPN connection is not available for this implementation,
so connectivity from the corporate network remains unverified.
