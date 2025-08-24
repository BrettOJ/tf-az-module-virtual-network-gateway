terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.100.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# -----------------------------
# Infra scaffolding for the demo
# -----------------------------
resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = var.tags
}

# Separate resource to obtain the subnet ID (required by VNG)
resource "azurerm_subnet" "gateway" {
  name                 = "GatewaySubnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.gateway_subnet_prefix]
}

# Public IP(s) for the VPN gateway frontends:
# - Active/Standby => 1 PIP
# - Active/Active  => 2 PIPs
resource "azurerm_public_ip" "gw" {
  count               = var.active_active ? 2 : 1
  name                = format("%s-pip-%02d", var.gateway_name, count.index)
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  allocation_method = "Static"
  sku               = var.public_ip_sku # For VpnGw SKUs typically "Standard". UltraPerformance (ER) requires "Basic"
  tags              = var.tags
}

# ----------------------------------------
# Call your Virtual Network Gateway module
# ----------------------------------------
module "vng" {
  # Adjust this path to wherever you placed the module files
  source = "../"

  name                = var.gateway_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  type       = var.gateway_type          # "Vpn" or "ExpressRoute"
  vpn_type   = var.vpn_type              # "RouteBased" or "PolicyBased"
  sku        = var.gateway_sku
  generation = var.generation

  active_active = var.active_active
  enable_bgp    = var.enable_bgp

  default_local_network_gateway_id      = var.default_local_network_gateway_id
  private_ip_address_enabled            = var.private_ip_address_enabled
  bgp_route_translation_for_nat_enabled = var.bgp_route_translation_for_nat_enabled
  dns_forwarding_enabled                = var.dns_forwarding_enabled
  ip_sec_replay_protection_enabled      = var.ip_sec_replay_protection_enabled
  remote_vnet_traffic_enabled           = var.remote_vnet_traffic_enabled
  virtual_wan_traffic_enabled           = var.virtual_wan_traffic_enabled
  edge_zone                             = var.edge_zone

  # Build ip_configuration array from the infra we created above
  ip_configuration = var.active_active ? [
    {
      name                  = "gw-ipconfig-0"
      subnet_id             = azurerm_subnet.gateway.id
      public_ip_address_id  = azurerm_public_ip.gw[0].id
      private_ip_address_allocation = "Dynamic"
    },
    {
      name                  = "gw-ipconfig-1"
      subnet_id             = azurerm_subnet.gateway.id
      public_ip_address_id  = azurerm_public_ip.gw[1].id
      private_ip_address_allocation = "Dynamic"
    }
  ] : [
    {
      name                  = "gw-ipconfig-0"
      subnet_id             = azurerm_subnet.gateway.id
      public_ip_address_id  = azurerm_public_ip.gw[0].id
      private_ip_address_allocation = "Dynamic"
    }
  ]

  # Optional advanced config (pass-throughs)
  bgp_settings             = var.bgp_settings
  custom_route             = var.custom_route
  policy_group             = var.policy_group
  vpn_client_configuration = var.vpn_client_configuration

  tags = var.tags
}

# Handy outputs
output "vng_id" {
  value = module.vng.id
}
output "vng_name" {
  value = module.vng.name
}
output "vng_location" {
  value = module.vng.location
}
