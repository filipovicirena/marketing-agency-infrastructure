resource "azurerm_network_security_group" "frontend_integration" {
  name                = "nsg-${var.project}-${var.environment}-${var.location_short}-frontend"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.common_tags
}

resource "azurerm_network_security_group" "backend_integration" {
  name                = "nsg-${var.project}-${var.environment}-${var.location_short}-backend"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.common_tags
}

resource "azurerm_network_security_group" "sql_private_endpoint" {
  name                = "nsg-${var.project}-${var.environment}-${var.location_short}-sql"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.common_tags
}

resource "azurerm_network_security_group" "other_private_endpoints" {
  name                = "nsg-${var.project}-${var.environment}-${var.location_short}-private-endpoints"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.common_tags
}
