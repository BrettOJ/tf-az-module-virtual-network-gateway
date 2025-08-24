variable "name" {
  type        = string
  description = "Name of the Virtual Network Gateway."
}

variable "location" {
  type        = string
  description = "Azure region for the Virtual Network Gateway."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group where the gateway is created."
}

variable "type" {
  type        = string
  description = "Type of gateway: Vpn or ExpressRoute."
  validation {
    condition     = contains(["Vpn", "ExpressRoute"], var.type)
    error_message = "type must be one of: Vpn, ExpressRoute."
  }
}

variable "vpn_type" {
  type        = string
  default     = "RouteBased"
  description = "Routing type for VPN gateways. Valid: RouteBased, PolicyBased."
  validation {
    condition     = contains(["RouteBased", "PolicyBased"], var.vpn_type)
    error_message = "vpn_type must be RouteBased or PolicyBased."
  }
}

variable "sku" {
  type        = string
  description = "Gateway SKU."
  validation {
    condition = contains([
      "Basic","Standard","HighPerformance","UltraPerformance",
      "ErGw1AZ","ErGw2AZ","ErGw3AZ",
      "VpnGw1","VpnGw2","VpnGw3","VpnGw4","VpnGw5",
      "VpnGw1AZ","VpnGw2AZ","VpnGw3AZ","VpnGw4AZ","VpnGw5AZ"
    ], var.sku)
    error_message = "sku must be one of the documented Azure gateway SKUs."
  }
}

variable "generation" {
  type        = string
  default     = null
  nullable    = true
  description = "Gateway generation: Generation1, Generation2, or None."
  validation {
    condition     = var.generation == null || contains(["Generation1","Generation2","None"], var.generation)
    error_message = "generation must be null, Generation1, Generation2, or None."
  }
}

variable "active_active" {
  type        = bool
  default     = false
  description = "Whether to create an active-active gateway."
}

variable "default_local_network_gateway_id" {
  type        = string
  default     = null
  nullable    = true
  description = "ID of default Local Network Gateway for forced tunneling."
}

variable "edge_zone" {
  type        = string
  default     = null
  nullable    = true
  description = "Edge Zone name within the Azure region (optional)."
}

variable "enable_bgp" {
  type        = bool
  default     = false
  description = "Enable BGP on the gateway."
}

variable "private_ip_address_enabled" {
  type        = bool
  default     = false
  description = "Enable private IP for connections."
}

variable "bgp_route_translation_for_nat_enabled" {
  type        = bool
  default     = false
  description = "Enable BGP Route Translation for NAT."
}

variable "dns_forwarding_enabled" {
  type        = bool
  default     = false
  description = "Enable DNS forwarding."
}

variable "ip_sec_replay_protection_enabled" {
  type        = bool
  default     = true
  description = "Enable IPsec replay protection."
}

variable "remote_vnet_traffic_enabled" {
  type        = bool
  default     = false
  description = "Enable traffic from other Azure VNets."
}

variable "virtual_wan_traffic_enabled" {
  type        = bool
  default     = false
  description = "Enable traffic from remote Virtual WAN networks."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Resource tags."
}

variable "ip_configuration" {
  description = "List of 1..3 IP configuration blocks."
  type = list(object({
    name                          = optional(string)
    private_ip_address_allocation = optional(string, "Dynamic")
    subnet_id                     = string
    public_ip_address_id          = optional(string)
  }))
  validation {
    condition = (
      var.active_active
      ? (length(var.ip_configuration) >= 2 && length(var.ip_configuration) <= 3)
      : (length(var.ip_configuration) == 1)
    )
    error_message = "Provide exactly 1 ip_configuration for active-standby, or 2..3 for active-active (3 is required only for zone-redundant P2S)."
  }
  validation {
    condition     = alltrue([for c in var.ip_configuration : coalesce(c.private_ip_address_allocation, "Dynamic") == "Dynamic"])
    error_message = "private_ip_address_allocation must be Dynamic for all ip_configuration blocks."
  }
}

variable "bgp_settings" {
  description = "BGP settings (optional)."
  type = object({
    asn               = optional(number)
    peer_weight       = optional(number)
    peering_addresses = optional(list(object({
      ip_configuration_name = optional(string)
      apipa_addresses       = optional(list(string))
    })), [])
  })
  default  = null
  nullable = true
}

variable "custom_route" {
  description = "Custom route prefixes (optional)."
  type = object({
    address_prefixes = list(string)
  })
  default  = null
  nullable = true
}

variable "policy_group" {
  description = "List of policy groups for P2S."
  type = list(object({
    name        = string
    is_default  = optional(bool, false)
    priority    = optional(number, 0)
    policy_member = list(object({
      name  = string
      type  = string   # AADGroupId | CertificateGroupId | RadiusAzureGroupId
      value = string
    }))
  }))
  default = []
}

variable "vpn_client_configuration" {
  description = "Point-to-site VPN client configuration (optional)."
  type = object({
    address_space       = list(string)

    # AAD (requires OpenVPN; SSTP/IkeV2 incompatible when AAD is used)
    aad_tenant   = optional(string)
    aad_audience = optional(string)
    aad_issuer   = optional(string)

    # IPsec policy (one or more)
    ipsec_policy = optional(list(object({
      dh_group                  = string
      ike_encryption            = string
      ike_integrity             = string
      ipsec_encryption          = string
      ipsec_integrity           = string
      pfs_group                 = string
      sa_lifetime_in_seconds    = number
      sa_data_size_in_kilobytes = number
    })), [])

    # Certs
    root_certificate = optional(list(object({
      name             = string
      public_cert_data = string
    })), [])
    revoked_certificate = optional(list(object({
      name       = string
      thumbprint = string
    })), [])

    # RADIUS (either multiple servers or single address/secret)
    radius_server = optional(list(object({
      address = string
      secret  = string
      score   = number
    })), [])
    radius_server_address = optional(string)
    radius_server_secret  = optional(string)

    vpn_client_protocols = optional(list(string), []) # SSTP | IkeV2 | OpenVPN
    vpn_auth_types       = optional(list(string), []) # AAD | Radius | Certificate

    virtual_network_gateway_client_connection = optional(list(object({
      name               = string
      policy_group_names = list(string)
      address_prefixes   = list(string)
    })), [])
  })
  default  = null
  nullable = true

}
