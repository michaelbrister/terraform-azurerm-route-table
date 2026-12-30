# Azure route table

Creates a route table and optional subnet associations. BGP propagation is enabled by default. The complete example sends a private prefix to a virtual appliance. Supply a reachable forwarding appliance before using the route.

See [basic](examples/basic) and [complete](examples/complete) for examples. Replace sample resource IDs and address ranges before use.

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "route_table" {
  source              = "../tf-module-azurerm-route-table"
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
}
```

## Development

Terraform downloads these monitoring modules from GitHub at v0.1.0 during initialization.

- `tf-module-azurerm-monitor-activity-log-alert`

Run `make test` for offline checks, `make test-integration` for mocked provider plans and example validation, and `make check` for formatting, validation, TFLint, Trivy, documentation and tests. Refresh documentation with `make docs`. No live deployment is required.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_activity_alert"></a> [activity\_alert](#module\_activity\_alert) | git::https://github.com/michaelbrister/tf-module-azurerm-monitor-activity-log-alert.git | v0.1.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_route.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route) | resource |
| [azurerm_route_table.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route_table) | resource |
| [azurerm_subnet_route_table_association.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_route_table_association) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_bgp_route_propagation_enabled"></a> [bgp\_route\_propagation\_enabled](#input\_bgp\_route\_propagation\_enabled) | Propagate learned gateway routes. | `bool` | `true` | no |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region for the resource. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_monitoring"></a> [monitoring](#input\_monitoring) | Optional administrative alerts and notification groups. | <pre>object({<br/>    activity_alerts = optional(map(object({<br/>      enabled          = optional(bool, true)<br/>      operation_name   = string<br/>      status           = optional(string)<br/>      action_group_ids = optional(list(string))<br/>    })), {})<br/>    enabled          = optional(bool, true)<br/>    action_group_ids = optional(list(string), [])<br/>  })</pre> | `{}` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Explicit resource name. Retain the rt- prefix. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Existing resource group that owns the resource. | `string` | n/a | yes |
| <a name="input_routes"></a> [routes](#input\_routes) | Routes keyed by name. Prefixes may be CIDRs or supported service tags. | `map(object({ address_prefix = string, next_hop_type = string, next_hop_in_ip_address = optional(string) }))` | `{}` | no |
| <a name="input_subnet_ids"></a> [subnet\_ids](#input\_subnet\_ids) | Subnets associated with this resource. Use stable keys even when the IDs are not yet known. | `map(string)` | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (rt-<workload>-<environment>[-<location\_short>][-<instance>]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_activity_alert_ids"></a> [activity\_alert\_ids](#output\_activity\_alert\_ids) | Activity alert ids. |
| <a name="output_id"></a> [id](#output\_id) | Id. |
| <a name="output_name"></a> [name](#output\_name) | Name. |
| <a name="output_route_ids"></a> [route\_ids](#output\_route\_ids) | Route ids. |
| <a name="output_subnet_association_ids"></a> [subnet\_association\_ids](#output\_subnet\_association\_ids) | Subnet association ids. |
<!-- END_TF_DOCS -->