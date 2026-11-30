# Marketing Agency - Azure Infrastructure

## Project Overview

This project implements Azure cloud infrastructure for a marketing agency using Terraform and Azure DevOps YAML pipelines.

The infrastructure and deployment processes are designed with security, network isolation, automation, and monitoring in mind.

## Technology Stack

- Microsoft Azure
- Terraform
- Azure DevOps
- Azure DevOps YAML Pipelines
- .NET 10
- Azure SQL Database
- Azure Cache for Redis
- Azure Storage
- Azure Key Vault
- Azure Monitor

## Infrastructure Components

- Frontend App Service (Basic tier)
- Backend API App Service (Basic tier)
- Azure Cache for Redis (Basic tier)
- Azure SQL Database (Basic tier)
- Application Blob Storage Account (Standard LRS)
- Terraform State Storage Account (Standard LRS)
- Azure Key Vault
- Azure Virtual Network and network security controls
- Managed Identities
- Monitoring and alerting

## Repository Structure

- `terraform/` - Infrastructure as Code
- `pipelines/` - Azure DevOps YAML pipelines
- `docs/` - Architecture and implementation documentation

## Deployment

Infrastructure provisioning and destruction will be automated using Azure DevOps pipelines.

Application build and deployment processes will also be automated using YAML pipelines.

## Security

The project aims to implement:

- Frontend-only public access
- Private communication between Azure services
- Least-privilege network access
- Managed identities
- Secure secret management through Key Vault

## Known Limitations

Levi9 VPN access is currently unavailable. VPN-dependent connectivity will be documented and identified separately from verified functionality.
