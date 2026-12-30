variables {
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
}
run "naming" {
  command = plan
  assert {
    condition     = local.name == "${local.caf_prefix}-orders-dev"
    error_message = "Check generated name."
  }
}
run "invalid_routes" {
  command = plan
  variables { routes = { bad = { address_prefix = "0.0.0.0/0", next_hop_type = "VirtualAppliance" } } }
  expect_failures = [var.routes]
}
run "invalid_subnet_ids" {
  command = plan
  variables { subnet_ids = { a = "bad" } }
  expect_failures = [var.subnet_ids]
}
