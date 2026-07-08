output "linux_hostnames" {
  value = [for vm in azurerm_linux_virtual_machine.linux_vm : vm.computer_name]
}

output "linux_fqdns" {
  value = [for pip in azurerm_public_ip.linux_pip : pip.fqdn]
}

output "linux_private_ips" {
  value = [for nic in azurerm_network_interface.linux_nic : nic.private_ip_address]
}

output "linux_public_ips" {
  value = [for pip in azurerm_public_ip.linux_pip : pip.ip_address]
}

output "linux_vm_ids" {
  value = [for vm in azurerm_linux_virtual_machine.linux_vm : vm.id]
}

output "linux_nic_ids" {
  value = [for nic in azurerm_network_interface.linux_nic : nic.id]
}


