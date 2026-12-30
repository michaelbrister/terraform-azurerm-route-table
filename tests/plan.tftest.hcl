mock_provider "azurerm" {}
variables {
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
}
run "defaults" {
  command = plan
  assert {
    condition     = azurerm_route_table.this.bgp_route_propagation_enabled && length(output.route_ids) == 0
    error_message = "Unexpected defaults configuration."
  }
}
run "complete" {
  command = plan
  variables {
    subnet_ids = { workloads = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/virtualNetworks/vnet-orders/subnets/workloads" }
    routes     = { office = { address_prefix = "10.30.0.0/16", next_hop_type = "VirtualAppliance", next_hop_in_ip_address = "10.0.1.4" } }
  }
  assert {
    condition     = azurerm_route.this["office"].next_hop_in_ip_address == "10.0.1.4" && length(output.subnet_association_ids) == 1
    error_message = "Unexpected complete configuration."
  }
}
