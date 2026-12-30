variable "workload" {
  description = "Short workload or application name used in CAF naming (rt-<workload>-<environment>[-<location_short>][-<instance>])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}

variable "name_override" {
  description = "Explicit resource name. Retain the rt- prefix."
  type        = string
  default     = null
  validation {
    condition     = length(var.name_override == null ? local.generated_name : var.name_override) <= 60 && can(regex("^rt-[a-z0-9]+(-[a-z0-9]+)*$", var.name_override == null ? local.generated_name : lower(var.name_override)))
    error_message = "Use a rt- name of at most 60 characters with alphanumeric segments and single hyphens."
  }
}

variable "resource_group_name" {
  description = "Existing resource group that owns the resource."
  type        = string
  nullable    = false
}

variable "location" {
  description = "Azure region for the resource."
  type        = string
  nullable    = false
}

variable "enable_default_tags" {
  description = "When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Map of resource tags to apply to the resources. Overrides default tags on matching keys."
  type        = map(string)
  default     = {}
}

variable "monitoring" {
  description = "Optional administrative alerts and notification groups."
  type = object({
    activity_alerts = optional(map(object({
      enabled          = optional(bool, true)
      operation_name   = string
      status           = optional(string)
      action_group_ids = optional(list(string))
    })), {})
    enabled          = optional(bool, true)
    action_group_ids = optional(list(string), [])
  })
  default  = {}
  nullable = false
}

variable "subnet_ids" {
  description = "Subnets associated with this resource. Use stable keys even when the IDs are not yet known."
  type        = map(string)
  default     = {}
  nullable    = false
  validation {
    condition     = length(distinct([for id in values(var.subnet_ids) : lower(id)])) == length(var.subnet_ids) && alltrue([for id in values(var.subnet_ids) : can(regex("(?i)^/subscriptions/[^/]+/resourceGroups/[^/]+/providers/Microsoft[.]Network/virtualNetworks/[^/]+/subnets/[^/]+$", id))])
    error_message = "Supply unique Azure resource IDs for subnet_ids."
  }
}

variable "bgp_route_propagation_enabled" {
  description = "Propagate learned gateway routes."
  type        = bool
  default     = true
  nullable    = false
}

variable "routes" {
  description = "Routes keyed by name. Prefixes may be CIDRs or supported service tags."
  type        = map(object({ address_prefix = string, next_hop_type = string, next_hop_in_ip_address = optional(string) }))
  default     = {}
  nullable    = false
  validation {
    condition = length(distinct([for r in var.routes : lower(r.address_prefix)])) == length(var.routes) && alltrue([for r in var.routes : try(
      (can(cidrhost(r.address_prefix, 0)) || can(regex("^[A-Za-z][A-Za-z0-9.]*$", r.address_prefix))) &&
      contains(["VirtualNetworkGateway", "VnetLocal", "Internet", "VirtualAppliance", "None"], r.next_hop_type) &&
    (r.next_hop_type == "VirtualAppliance" ? can(cidrhost("${r.next_hop_in_ip_address}/32", 0)) : r.next_hop_in_ip_address == null), false)])
    error_message = "Use unique destination prefixes. Only VirtualAppliance routes require a next hop IP address."
  }
}
