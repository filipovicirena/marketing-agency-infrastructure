resource "azurerm_subnet_network_security_group_association" "frontend_integration" {
  subnet_id                 = azurerm_subnet.frontend_integration.id
  network_security_group_id = azurerm_network_security_group.frontend_integration.id
}

resource "azurerm_subnet_network_security_group_association" "backend_integration" {
  subnet_id                 = azurerm_subnet.backend_integration.id
  network_security_group_id = azurerm_network_security_group.backend_integration.id
}

resource "azurerm_subnet_network_security_group_association" "sql_private_endpoint" {
  subnet_id                 = azurerm_subnet.sql_private_endpoint.id
  network_security_group_id = azurerm_network_security_group.sql_private_endpoint.id
}

resource "azurerm_subnet_network_security_group_association" "other_private_endpoints" {
  subnet_id                 = azurerm_subnet.other_private_endpoints.id
  network_security_group_id = azurerm_network_security_group.other_private_endpoints.id
}
