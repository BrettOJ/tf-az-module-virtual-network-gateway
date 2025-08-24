resource "azurerm_virtual_network_gateway" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  // Core settings
  type     = var.type
  vpn_type = var.vpn_type
  sku      = var.sku
  generation = var.generation

  // Modes & features
  active_active                         = var.active_active
  enable_bgp                            = var.enable_bgp
  default_local_network_gateway_id      = var.default_local_network_gateway_id
  private_ip_address_enabled            = var.private_ip_address_enabled
  bgp_route_translation_for_nat_enabled = var.bgp_route_translation_for_nat_enabled
  dns_forwarding_enabled                = var.dns_forwarding_enabled
  ip_sec_replay_protection_enabled      = var.ip_sec_replay_protection_enabled
  remote_vnet_traffic_enabled           = var.remote_vnet_traffic_enabled
  virtual_wan_traffic_enabled           = var.virtual_wan_traffic_enabled
  edge_zone                             = var.edge_zone

  // IP configurations (1..3)
  dynamic "ip_configuration" {
    for_each = var.ip_configuration
    content {
      name                          = coalesce(ip_configuration.value.name, "vnetGatewayConfig")
      private_ip_address_allocation = coalesce(ip_configuration.value.private_ip_address_allocation, "Dynamic")
      subnet_id                     = ip_configuration.value.subnet_id
      public_ip_address_id          = lookup(ip_configuration.value, "public_ip_address_id", null)
    }
  }

  // BGP
  dynamic "bgp_settings" {
    for_each = var.bgp_settings == null ? [] : [var.bgp_settings]
    content {
      asn         = lookup(bgp_settings.value, "asn", null)
      peer_weight = lookup(bgp_settings.value, "peer_weight", null)

      dynamic "peering_addresses" {
        for_each = lookup(bgp_settings.value, "peering_addresses", [])
        content {
          ip_configuration_name = lookup(peering_addresses.value, "ip_configuration_name", null)
          apipa_addresses       = lookup(peering_addresses.value, "apipa_addresses", null)
        }
      }
    }
  }

  // Custom routes
  dynamic "custom_route" {
    for_each = var.custom_route == null ? [] : [var.custom_route]
    content {
      address_prefixes = var.custom_route.address_prefixes
    }
  }

  // Policy groups
  dynamic "policy_group" {
    for_each = var.policy_group
    content {
      name       = policy_group.value.name
      is_default = lookup(policy_group.value, "is_default", false)
      priority   = lookup(policy_group.value, "priority", 0)

      dynamic "policy_member" {
        for_each = lookup(policy_group.value, "policy_member", [])
        content {
          name  = policy_member.value.name
          type  = policy_member.value.type
          value = policy_member.value.value
        }
      }
    }
  }

  // P2S VPN client configuration
  dynamic "vpn_client_configuration" {
    for_each = var.vpn_client_configuration == null ? [] : [var.vpn_client_configuration]
    content {
      address_space         = vpn_client_configuration.value.address_space
      aad_tenant            = lookup(vpn_client_configuration.value, "aad_tenant", null)
      aad_audience          = lookup(vpn_client_configuration.value, "aad_audience", null)
      aad_issuer            = lookup(vpn_client_configuration.value, "aad_issuer", null)
      radius_server_address = lookup(vpn_client_configuration.value, "radius_server_address", null)
      radius_server_secret  = lookup(vpn_client_configuration.value, "radius_server_secret", null)
      vpn_client_protocols  = lookup(vpn_client_configuration.value, "vpn_client_protocols", null)
      vpn_auth_types        = lookup(vpn_client_configuration.value, "vpn_auth_types", null)

      dynamic "root_certificate" {
        for_each = lookup(vpn_client_configuration.value, "root_certificate", [])
        content {
          name             = root_certificate.value.name
          public_cert_data = root_certificate.value.public_cert_data
        }
      }

      dynamic "revoked_certificate" {
        for_each = lookup(vpn_client_configuration.value, "revoked_certificate", [])
        content {
          name       = revoked_certificate.value.name
          thumbprint = revoked_certificate.value.thumbprint
        }
      }

      dynamic "radius_server" {
        for_each = lookup(vpn_client_configuration.value, "radius_server", [])
        content {
          address = radius_server.value.address
          secret  = radius_server.value.secret
          score   = radius_server.value.score
        }
      }

      dynamic "ipsec_policy" {
        for_each = lookup(vpn_client_configuration.value, "ipsec_policy", [])
        content {
          dh_group                  = ipsec_policy.value.dh_group
          ike_encryption            = ipsec_policy.value.ike_encryption
          ike_integrity             = ipsec_policy.value.ike_integrity
          ipsec_encryption          = ipsec_policy.value.ipsec_encryption
          ipsec_integrity           = ipsec_policy.value.ipsec_integrity
          pfs_group                 = ipsec_policy.value.pfs_group
          sa_lifetime_in_seconds    = ipsec_policy.value.sa_lifetime_in_seconds
          sa_data_size_in_kilobytes = ipsec_policy.value.sa_data_size_in_kilobytes
        }
      }

      dynamic "virtual_network_gateway_client_connection" {
        for_each = lookup(vpn_client_configuration.value, "virtual_network_gateway_client_connection", [])
        content {
          name               = virtual_network_gateway_client_connection.value.name
          policy_group_names = virtual_network_gateway_client_connection.value.policy_group_names
          address_prefixes   = virtual_network_gateway_client_connection.value.address_prefixes
        }
      }
    }
  }

  tags = var.tags
}
