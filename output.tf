output "id" {
  description = "Resource ID of the Virtual Network Gateway."
  value       = azurerm_virtual_network_gateway.this.id
}

output "name" {
  description = "Name of the Virtual Network Gateway."
  value       = azurerm_virtual_network_gateway.this.name
}

output "location" {
  description = "Location of the Virtual Network Gateway."
  value       = azurerm_virtual_network_gateway.this.location
}

output "resource_group_name" {
  description = "Resource group name."
  value       = azurerm_virtual_network_gateway.this.resource_group_name
}

output "sku" {
  description = "SKU of the gateway."
  value       = azurerm_virtual_network_gateway.this.sku
}

output "type" {
  description = "Type of the gateway (Vpn or ExpressRoute)."
  value       = azurerm_virtual_network_gateway.this.type
}

output "ip_configuration_effective" {
  description = "Effective IP configuration blocks applied to the gateway."
  value       = azurerm_virtual_network_gateway.this.ip_configuration
}

output "bgp_asn" {
  description = "BGP ASN in effect (if BGP is enabled)."
  value       = try(azurerm_virtual_network_gateway.this.bgp_settings[0].asn, null)
}
