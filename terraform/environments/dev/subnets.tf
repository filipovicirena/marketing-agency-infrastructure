resource "azurerm_subnet" "frontend_integration" {
  name                 = "snet-${var.project}-${var.environment}-${var.location_short}-frontend-integration"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.20.1.0/24"]

  delegation {
    name = "app-service-delegation"

    service_delegation {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }

  private_endpoint_network_policies = "Disabled"
}

resource "azurerm_subnet" "backend_integration" {
  name                 = "snet-${var.project}-${var.environment}-${var.location_short}-backend-integration"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.20.2.0/24"]

  delegation {
    name = "app-service-delegation"

    service_delegation {
      name    = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }

  private_endpoint_network_policies = "Disabled"
}

resource "azurerm_subnet" "sql_private_endpoint" {
  name                 = "snet-${var.project}-${var.environment}-${var.location_short}-sql-pe"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.20.10.0/24"]

  private_endpoint_network_policies = "NetworkSecurityGroupEnabled"
}

resource "azurerm_subnet" "other_private_endpoints" {
  name                 = "snet-${var.project}-${var.environment}-${var.location_short}-other-pe"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.20.20.0/24"]

  private_endpoint_network_policies = "NetworkSecurityGroupEnabled"
}
