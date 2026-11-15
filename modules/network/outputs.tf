output "subnet_id" {
  value = {
    for k, s in azurerm_subnet.subnets :
    k => s.id
  }
}

output "vnet_ids" {
  description = "Virtual Network resource IDs"

  value = {
    for key, vnet in azurerm_virtual_network.vnet :
    key => vnet.id
  }
}