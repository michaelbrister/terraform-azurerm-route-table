resource "azurerm_route_table" "this" {
  name                          = local.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  tags                          = local.tags
  bgp_route_propagation_enabled = var.bgp_route_propagation_enabled
}
