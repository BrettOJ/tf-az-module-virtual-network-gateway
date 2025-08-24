# tf-az-module-virtual-network-gateway
Terraform module to create an Azure Virtual Network Gateway

---
created: 2025-08-24T10:53:46 (UTC +08:00)
tags: []
source: https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway
author: 
---

# azurerm_virtual_network_gateway | Resources | hashicorp/azurerm | Terraform | Terraform Registry

> ## Excerpt
> Manages a Virtual Network Gateway to establish secure, cross-premises connectivity.

---
Manages a Virtual Network Gateway to establish secure, cross-premises connectivity.

## [Example Usage](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#example-usage)

```hcl
resource "azurerm_resource_group" "example" { name = "test" location = "West Europe" } resource "azurerm_virtual_network" "example" { name = "test" location = azurerm_resource_group.example.location resource_group_name = azurerm_resource_group.example.name address_space = ["10.0.0.0/16"] } resource "azurerm_subnet" "example" { name = "GatewaySubnet" resource_group_name = azurerm_resource_group.example.name virtual_network_name = azurerm_virtual_network.example.name address_prefixes = ["10.0.1.0/24"] } resource "azurerm_public_ip" "example" { name = "test" location = azurerm_resource_group.example.location resource_group_name = azurerm_resource_group.example.name allocation_method = "Dynamic" } resource "azurerm_virtual_network_gateway" "example" { name = "test" location = azurerm_resource_group.example.location resource_group_name = azurerm_resource_group.example.name type = "Vpn" vpn_type = "RouteBased" active_active = false enable_bgp = false sku = "Basic" ip_configuration { name = "vnetGatewayConfig" public_ip_address_id = azurerm_public_ip.example.id private_ip_address_allocation = "Dynamic" subnet_id = azurerm_subnet.example.id } vpn_client_configuration { address_space = ["10.2.0.0/24"] root_certificate { name = "DigiCert-Federated-ID-Root-CA" public_cert_data = <<EOF MIIDuzCCAqOgAwIBAgIQCHTZWCM+IlfFIRXIvyKSrjANBgkqhkiG9w0BAQsFADBn MQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3 d3cuZGlnaWNlcnQuY29tMSYwJAYDVQQDEx1EaWdpQ2VydCBGZWRlcmF0ZWQgSUQg Um9vdCBDQTAeFw0xMzAxMTUxMjAwMDBaFw0zMzAxMTUxMjAwMDBaMGcxCzAJBgNV BAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdp Y2VydC5jb20xJjAkBgNVBAMTHURpZ2lDZXJ0IEZlZGVyYXRlZCBJRCBSb290IENB MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAvAEB4pcCqnNNOWE6Ur5j QPUH+1y1F9KdHTRSza6k5iDlXq1kGS1qAkuKtw9JsiNRrjltmFnzMZRBbX8Tlfl8 zAhBmb6dDduDGED01kBsTkgywYPxXVTKec0WxYEEF0oMn4wSYNl0lt2eJAKHXjNf GTwiibdP8CUR2ghSM2sUTI8Nt1Omfc4SMHhGhYD64uJMbX98THQ/4LMGuYegou+d GTiahfHtjn7AboSEknwAMJHCh5RlYZZ6B1O4QbKJ+34Q0eKgnI3X6Vc9u0zf6DH8 Dk+4zQDYRRTqTnVO3VT8jzqDlCRuNtq6YvryOWN74/dq8LQhUnXHvFyrsdMaE1X2 DwIDAQABo2MwYTAPBgNVHRMBAf8EBTADAQH/MA4GA1UdDwEB/wQEAwIBhjAdBgNV HQ4EFgQUGRdkFnbGt1EWjKwbUne+5OaZvRYwHwYDVR0jBBgwFoAUGRdkFnbGt1EW jKwbUne+5OaZvRYwDQYJKoZIhvcNAQELBQADggEBAHcqsHkrjpESqfuVTRiptJfP 9JbdtWqRTmOf6uJi2c8YVqI6XlKXsD8C1dUUaaHKLUJzvKiazibVuBwMIT84AyqR QELn3e0BtgEymEygMU569b01ZPxoFSnNXc7qDZBDef8WfqAV/sxkTi8L9BkmFYfL uGLOhRJOFprPdoDIUBB+tmCl3oDcBy3vnUeOEioz8zAkprcb3GHwHAK+vHmmfgcn WsfMLH4JCLa/tRYL+Rw/N3ybCkDp00s0WUZ+AoDywSl0Q/ZEnNY0MsFiw6LyIdbq M/s/1JRtO3bDSzD9TazRVzn2oBqzSa8VgIo5C1nOnoAKJTlsClJKvIhnRlaLQqk= EOF } revoked_certificate { name = "Verizon-Global-Root-CA" thumbprint = "912198EEF23DCAC40939312FEE97DD560BAE49B1" } } }
```

## [Argument Reference](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#argument-reference)

The following arguments are supported:

-   [`ip_configuration`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ip_configuration-1) - (Required) One or more (up to 3) `ip_configuration` blocks documented below. Changing this forces a new resource to be created. An active-standby gateway requires exactly one `ip_configuration` block, an active-active gateway requires exactly two `ip_configuration` blocks whereas an active-active zone redundant gateway with P2S configuration requires exactly three `ip_configuration` blocks.
    
-   [`location`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#location-1) - (Required) The location/region where the Virtual Network Gateway is located. Changing this forces a new resource to be created.
    
-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-1) - (Required) The name of the Virtual Network Gateway. Changing this forces a new resource to be created.
    
-   [`resource_group_name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#resource_group_name-1) - (Required) The name of the resource group in which to create the Virtual Network Gateway. Changing this forces a new resource to be created.
    
-   [`sku`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#sku-1) - (Required) Configuration of the size and capacity of the virtual network gateway. Valid options are `Basic`, `Standard`, `HighPerformance`, `UltraPerformance`, `ErGw1AZ`, `ErGw2AZ`, `ErGw3AZ`, `VpnGw1`, `VpnGw2`, `VpnGw3`, `VpnGw4`,`VpnGw5`, `VpnGw1AZ`, `VpnGw2AZ`, `VpnGw3AZ`,`VpnGw4AZ` and `VpnGw5AZ` and depend on the `type`, `vpn_type` and `generation` arguments. A `PolicyBased` gateway only supports the `Basic` SKU. Further, the `UltraPerformance` SKU is only supported by an `ExpressRoute` gateway.
    

-   [`type`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#type-1) - (Required) The type of the Virtual Network Gateway. Valid options are `Vpn` or `ExpressRoute`. Changing the type forces a new resource to be created.

___

-   [`active_active`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#active_active-1) - (Optional) If `true`, an active-active Virtual Network Gateway will be created. An active-active gateway requires a `HighPerformance` or an `UltraPerformance` SKU. If `false`, an active-standby gateway will be created. Defaults to `false`.
    
-   [`default_local_network_gateway_id`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#default_local_network_gateway_id-1) - (Optional) The ID of the local network gateway through which outbound Internet traffic from the virtual network in which the gateway is created will be routed (_forced tunnelling_). Refer to the [Azure documentation on forced tunnelling](https://docs.microsoft.com/azure/vpn-gateway/vpn-gateway-forced-tunneling-rm). If not specified, forced tunnelling is disabled.
    
-   [`edge_zone`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#edge_zone-1) - (Optional) Specifies the Edge Zone within the Azure Region where this Virtual Network Gateway should exist. Changing this forces a new Virtual Network Gateway to be created.
    
-   [`enable_bgp`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#enable_bgp-1) - (Optional) If `true`, BGP (Border Gateway Protocol) will be enabled for this Virtual Network Gateway. Defaults to `false`.
    
-   [`bgp_settings`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#bgp_settings-1) - (Optional) A `bgp_settings` block which is documented below. In this block the BGP specific settings can be defined.
    
-   [`custom_route`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#custom_route-1) - (Optional) A `custom_route` block as defined below. Specifies a custom routes address space for a virtual network gateway and a VpnClient.
    
-   [`generation`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#generation-1) - (Optional) The Generation of the Virtual Network gateway. Possible values include `Generation1`, `Generation2` or `None`. Changing this forces a new resource to be created.
    

-   [`private_ip_address_enabled`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#private_ip_address_enabled-1) - (Optional) Should private IP be enabled on this gateway for connections? Changing this forces a new resource to be created.
    
-   [`bgp_route_translation_for_nat_enabled`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#bgp_route_translation_for_nat_enabled-1) - (Optional) Is BGP Route Translation for NAT enabled? Defaults to `false`.
    
-   [`dns_forwarding_enabled`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#dns_forwarding_enabled-1) - (Optional) Is DNS forwarding enabled?
    
-   [`ip_sec_replay_protection_enabled`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ip_sec_replay_protection_enabled-1) - (Optional) Is IP Sec Replay Protection enabled? Defaults to `true`.
    
-   [`policy_group`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#policy_group-1) - (Optional) One or more `policy_group` blocks as defined below.
    
-   [`remote_vnet_traffic_enabled`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#remote_vnet_traffic_enabled-1) - (Optional) Is remote vnet traffic that is used to configure this gateway to accept traffic from other Azure Virtual Networks enabled? Defaults to `false`.
    
-   [`virtual_wan_traffic_enabled`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#virtual_wan_traffic_enabled-1) - (Optional) Is remote vnet traffic that is used to configure this gateway to accept traffic from remote Virtual WAN networks enabled? Defaults to `false`.
    
-   [`tags`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#tags-1) - (Optional) A mapping of tags to assign to the resource.
    
-   [`vpn_client_configuration`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#vpn_client_configuration-1) - (Optional) A `vpn_client_configuration` block which is documented below. In this block the Virtual Network Gateway can be configured to accept IPSec point-to-site connections.
    
-   [`vpn_type`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#vpn_type-1) - (Optional) The routing type of the Virtual Network Gateway. Valid options are `RouteBased` or `PolicyBased`. Defaults to `RouteBased`. Changing this forces a new resource to be created.
    

___

The `ip_configuration` block supports:

-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-2) - (Optional) A user-defined name of the IP configuration. Defaults to `vnetGatewayConfig`.
    
-   [`private_ip_address_allocation`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#private_ip_address_allocation-1) - (Optional) Defines how the private IP address of the gateways virtual interface is assigned. The only valid value is `Dynamic` for Virtual Network Gateway (`Static` is not supported by the service yet). Defaults to `Dynamic`.
    
-   [`subnet_id`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#subnet_id-1) - (Required) The ID of the gateway subnet of a virtual network in which the virtual network gateway will be created. It is mandatory that the associated subnet is named `GatewaySubnet`. Therefore, each virtual network can contain at most a single Virtual Network Gateway.
    
-   [`public_ip_address_id`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#public_ip_address_id-1) - (Optional) The ID of the public IP address to associate with the Virtual Network Gateway.
    

___

The `policy_group` block supports:

-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-3) - (Required) The name of the Virtual Network Gateway Policy Group.
    
-   [`policy_member`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#policy_member-1) - (Required) One or more `policy_member` blocks as defined below.
    
-   [`is_default`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#is_default-1) - (Optional) Is this a Default Virtual Network Gateway Policy Group? Defaults to `false`.
    
-   [`priority`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#priority-1) - (Optional) The priority for the Virtual Network Gateway Policy Group. Defaults to `0`.
    

___

The `policy_member` block supports:

-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-4) - (Required) The name of the Virtual Network Gateway Policy Group Member.
    
-   [`type`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#type-2) - (Required) The VPN Policy Member attribute type. Possible values are `AADGroupId`, `CertificateGroupId` and `RadiusAzureGroupId`.
    
-   [`value`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#value-1) - (Required) The value of attribute that is used for this Virtual Network Gateway Policy Group Member.
    

___

The `vpn_client_configuration` block supports:

-   [`address_space`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#address_space-1) - (Required) The address space out of which IP addresses for vpn clients will be taken. You can provide more than one address space, e.g. in CIDR notation.
    
-   [`aad_tenant`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#aad_tenant-1) - (Optional) AzureAD Tenant URL
    
-   [`aad_audience`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#aad_audience-1) - (Optional) The client id of the Azure VPN application. See [Create an Active Directory (AD) tenant for P2S OpenVPN protocol connections](https://docs.microsoft.com/en-gb/azure/vpn-gateway/openvpn-azure-ad-tenant-multi-app) for values
    
-   [`aad_issuer`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#aad_issuer-1) - (Optional) The STS url for your tenant
    
-   [`ipsec_policy`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ipsec_policy-1) - (Optional) An `ipsec_policy` block as defined below.
    
-   [`root_certificate`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#root_certificate-1) - (Optional) One or more `root_certificate` blocks which are defined below. These root certificates are used to sign the client certificate used by the VPN clients to connect to the gateway.
    
-   [`revoked_certificate`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#revoked_certificate-1) - (Optional) One or more `revoked_certificate` blocks which are defined below.
    
-   [`radius_server`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#radius_server-1) - (Optional) One or more `radius_server` blocks as defined below.
    
-   [`radius_server_address`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#radius_server_address-1) - (Optional) The address of the Radius server.
    
-   [`radius_server_secret`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#radius_server_secret-1) - (Optional) The secret used by the Radius server.
    
-   [`vpn_client_protocols`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#vpn_client_protocols-1) - (Optional) List of the protocols supported by the vpn client. The supported values are `SSTP`, `IkeV2` and `OpenVPN`. Values `SSTP` and `IkeV2` are incompatible with the use of `aad_tenant`, `aad_audience` and `aad_issuer`.
    
-   [`vpn_auth_types`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#vpn_auth_types-1) - (Optional) List of the vpn authentication types for the virtual network gateway. The supported values are `AAD`, `Radius` and `Certificate`.
    

-   [`virtual_network_gateway_client_connection`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#virtual_network_gateway_client_connection-1) - (Optional) One or more `virtual_network_gateway_client_connection` blocks as defined below.

___

The `bgp_settings` block supports:

-   [`asn`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#asn-1) - (Optional) The Autonomous System Number (ASN) to use as part of the BGP.
    
-   [`peering_addresses`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#peering_addresses-1) - (Optional) A list of `peering_addresses` blocks as defined below. Only one `peering_addresses` block can be specified except when `active_active` of this Virtual Network Gateway is `true`.
    
-   [`peer_weight`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#peer_weight-1) - (Optional) The weight added to routes which have been learned through BGP peering. Valid values can be between `0` and `100`.
    

___

A `custom_route` block supports the following:

-   [`address_prefixes`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#address_prefixes-1) - (Optional) A list of address blocks reserved for this virtual network in CIDR notation.

___

A `peering_addresses` block supports the following:

-   [`ip_configuration_name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ip_configuration_name-1) - (Optional) The name of the IP configuration of this Virtual Network Gateway. In case there are multiple `ip_configuration` blocks defined, this property is **required** to specify.
    
-   [`apipa_addresses`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#apipa_addresses-1) - (Optional) A list of Azure custom APIPA addresses assigned to the BGP peer of the Virtual Network Gateway.
    

___

The `root_certificate` block supports:

-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-5) - (Required) A user-defined name of the root certificate.
    
-   [`public_cert_data`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#public_cert_data-1) - (Required) The public certificate of the root certificate authority. The certificate must be provided in Base-64 encoded X.509 format (PEM). In particular, this argument _must not_ include the `-----BEGIN CERTIFICATE-----` or `-----END CERTIFICATE-----` markers, nor any newlines.
    

___

The `revoked_certificate` block supports:

-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-6) - (Required) Specifies the name of the certificate resource.
    
-   [`thumbprint`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#thumbprint-1) - (Required) Specifies the public data of the certificate.
    

___

The `ipsec_policy` block supports:

-   [`dh_group`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#dh_group-1) - (Required) The DH Group, used in IKE Phase 1. Possible values are `DHGroup1`, `DHGroup2`, `DHGroup14`, `DHGroup24`, `DHGroup2048`, `ECP256`, `ECP384` and `None`.
    
-   [`ike_encryption`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ike_encryption-1) - (Required) The IKE encryption algorithm, used for IKE Phase 2. Possible values are `AES128`, `AES192`, `AES256`, `DES`, `DES3`, `GCMAES128` and `GCMAES256`.
    
-   [`ike_integrity`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ike_integrity-1) - (Required) The IKE encryption integrity algorithm, used for IKE Phase 2. Possible values are `GCMAES128`, `GCMAES256`, `MD5`, `SHA1`, `SHA256` and `SHA384`.
    
-   [`ipsec_encryption`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ipsec_encryption-1) - (Required) The IPSec encryption algorithm, used for IKE phase 1. Possible values are `AES128`, `AES192`, `AES256`, `DES`, `DES3`, `GCMAES128`, `GCMAES192`, `GCMAES256` and `None`.
    
-   [`ipsec_integrity`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#ipsec_integrity-1) - (Required) The IPSec integrity algorithm, used for IKE phase 1. Possible values are `GCMAES128`, `GCMAES192`, `GCMAES256`, `MD5`, `SHA1` and `SHA256`.
    
-   [`pfs_group`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#pfs_group-1) - (Required) The Pfs Group, used in IKE Phase 2. Possible values are `ECP256`, `ECP384`, `PFS1`, `PFS2`, `PFS14`, `PFS24`, `PFS2048`, `PFSMM` and `None`.
    
-   [`sa_lifetime_in_seconds`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#sa_lifetime_in_seconds-1) - (Required) The IPSec Security Association lifetime in seconds for a Site-to-Site VPN tunnel. Possible values are between `300` and `172799`.
    
-   [`sa_data_size_in_kilobytes`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#sa_data_size_in_kilobytes-1) - (Required) The IPSec Security Association payload size in KB for a Site-to-Site VPN tunnel. Possible values are between `1024` and `2147483647`.
    

___

The `radius_server` block supports:

-   [`address`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#address-1) - (Required) The address of the Radius Server.
    
-   [`secret`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#secret-1) - (Required) The secret that is used to communicate with the Radius Server.
    
-   [`score`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#score-1) - (Required) The score of the Radius Server determines the priority of the server. Possible values are between `1` and `30`.
    

___

The `virtual_network_gateway_client_connection` block supports:

-   [`name`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#name-7) - (Required) The name of the Virtual Network Gateway Client Connection.
    
-   [`policy_group_names`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#policy_group_names-1) - (Required) A list of names of Virtual Network Gateway Policy Groups.
    
-   [`address_prefixes`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#address_prefixes-2) - (Required) A list of address prefixes for P2S VPN Client.
    

## [Attributes Reference](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#attributes-reference)

In addition to the Arguments listed above - the following Attributes are exported:

-   [`id`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#id-1) - The ID of the Virtual Network Gateway.
    
-   [`bgp_settings`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#bgp_settings-2) - A block of `bgp_settings`.
    

___

The `bgp_settings` block supports:

-   [`peering_addresses`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#peering_addresses-2) - A list of `peering_addresses` as defined below.

___

The `peering_addresses` block supports:

-   [`default_addresses`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#default_addresses-1) - A list of peering address assigned to the BGP peer of the Virtual Network Gateway.
    
-   [`tunnel_ip_addresses`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#tunnel_ip_addresses-1) - A list of tunnel IP addresses assigned to the BGP peer of the Virtual Network Gateway.
    

## [Timeouts](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#timeouts)

The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:

-   [`create`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#create-1) - (Defaults to 90 minutes) Used when creating the Virtual Network Gateway.
-   [`read`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#read-1) - (Defaults to 5 minutes) Used when retrieving the Virtual Network Gateway.
-   [`update`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#update-1) - (Defaults to 1 hour) Used when updating the Virtual Network Gateway.
-   [`delete`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#delete-1) - (Defaults to 1 hour) Used when deleting the Virtual Network Gateway.

## [Import](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#import)

Virtual Network Gateways can be imported using the `resource id`, e.g.

```shell
terraform import azurerm_virtual_network_gateway.exampleGateway /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/myGroup1/providers/Microsoft.Network/virtualNetworkGateways/myGateway1
```

## [API Providers](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#api-providers)

This resource uses the following Azure API Providers:

-   [`Microsoft.Network`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway#Microsoft.Network-1) - 2024-05-01
