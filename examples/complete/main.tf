provider "azurerm" {
  features {}
}

module "example" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  subnet_ids          = { workloads = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/virtualNetworks/vnet-orders/subnets/workloads" }
  routes              = { office = { address_prefix = "10.30.0.0/16", next_hop_type = "VirtualAppliance", next_hop_in_ip_address = "10.0.1.4" } }
}
