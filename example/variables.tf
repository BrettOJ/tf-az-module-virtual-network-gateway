# Basic environment
variable "rg_name" {
  type        = string
  description = "Resource Group name for the demo."
}
variable "location" {
  type        = string
  description = "Azure region, e.g., southeastasia."
}

# Networking scaffold
variable "vnet_name" {
  type        = string
  description = "VNet name."
}
variable "vnet_address_space" {
  type        = list(string)
  description = "VNet CIDRs."
}
variable "gateway_subnet_prefix" {
  type        = string
  description = "CIDR for the GatewaySubnet (must be named exactly 'GatewaySubnet')."
}

# Gateway identity & SKU
variable "gateway_name" {
  type        = string
  description = "Virtual Network Gateway name."
}
variable "gateway_sku" {
  type        = string
  description = "Gateway SKU, e.g., VpnGw2AZ."
}
variable "public_ip_sku" {
  type        = string
  default     = "Standard" # For UltraPerformance (ExpressRoute) you must use Basic
  description = "Public IP SKU for the gateway frontend(s)."
}

# Gateway mode/type
variable "gateway_type" {
  type        = string
  default     = "Vpn"
  description = "Gateway type: Vpn or ExpressRoute."
}
variable "vpn_type" {
  type        = string
  default     = "RouteBased"
  description = "Routing type for VPN gateways: RouteBased or PolicyBased."
}
variable "generation" {
  type        = string
  default     = null
  nullable    = true
  description = "Gateway generation: Generation1 | Generation2 | None | null."
}

variable "active_active" {
  type        = bool
  default     = false
  description = "Whether to deploy active-active (2 IP configs) or active-standby (1 IP config)."
}

# Feature toggles
variable "enable_bgp" {
  type        = bool
  default     = false
  description = "Enable BGP."
}
variable "private_ip_address_enabled" {
  type        = bool
  default     = false
}
variable "bgp_route_translation_for_nat_enabled" {
  type        = bool
  default     = false
}
variable "dns_forwarding_enabled" {
  type        = bool
  default     = false
}
variable "ip_sec_replay_protection_enabled" {
  type        = bool
  default     = true
}
variable "remote_vnet_traffic_enabled" {
  type        = bool
  default     = false
}
variable "virtual_wan_traffic_enabled" {
  type        = bool
  default     = false
}
variable "edge_zone" {
  type        = string
  default     = null
  nullable    = true
}
variable "default_local_network_gateway_id" {
  type        = string
  default     = null
  nullable    = true
  description = "ID for forced tunneling via a Local Network Gateway."
}

# Optional advanced structures (passthrough to module)
# Keeping these as 'any' keeps the root example concise while your module enforces structure.
variable "bgp_settings" {
  type        = any
  default     = null
}
variable "custom_route" {
  type        = any
  default     = null
}
variable "policy_group" {
  type        = any
  default     = []
}
variable "vpn_client_configuration" {
  type        = any
  default     = null
}

variable "tags" {
  type        = map(string)
  default     = {}
}
