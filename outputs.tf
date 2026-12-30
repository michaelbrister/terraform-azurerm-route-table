output "id" {
  description = "Id."
  value       = azurerm_route_table.this.id
}

output "name" {
  description = "Name."
  value       = azurerm_route_table.this.name
}

output "route_ids" {
  description = "Route ids."
  value       = { for key, route in azurerm_route.this : key => route.id }
}

output "activity_alert_ids" {
  description = "Activity alert ids."
  value       = { for k, v in module.activity_alert : k => v.id }
}

output "subnet_association_ids" {
  description = "Subnet association ids."
  value       = { for key, v in azurerm_subnet_route_table_association.this : key => v.id }
}
