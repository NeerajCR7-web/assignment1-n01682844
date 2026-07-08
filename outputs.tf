output "resource_group_name" {
  value = module.rgroup.resource_group_name
}

output "virtual_network_name" {
  value = module.network.vnet_name
}

output "subnet_name" {
  value = module.network.subnet_name
}

output "log_analytics_workspace_name" {
  value = module.common.log_analytics_workspace_name
}

output "recovery_services_vault_name" {
  value = module.common.recovery_services_vault_name
}

output "storage_account_name" {
  value = module.common.storage_account_name
}
output "linux_hostnames" {
  value = module.vmlinux.linux_hostnames
}

output "linux_fqdns" {
  value = module.vmlinux.linux_fqdns
}

output "linux_private_ips" {
  value = module.vmlinux.linux_private_ips
}

output "linux_public_ips" {
  value = module.vmlinux.linux_public_ips
}
output "windows_hostname" {
  value = module.vmwindows.windows_hostname
}

output "windows_fqdn" {
  value = module.vmwindows.windows_fqdn
}

output "windows_private_ip" {
  value = module.vmwindows.windows_private_ip
}

output "windows_public_ip" {
  value = module.vmwindows.windows_public_ip
}
output "data_disk_names" {
  value = module.datadisk.data_disk_names
}
output "load_balancer_name" {
  value = module.loadbalancer.load_balancer_name
}

output "load_balancer_public_ip" {
  value = module.loadbalancer.load_balancer_public_ip
}

output "load_balancer_fqdn" {
  value = module.loadbalancer.load_balancer_fqdn
}
output "database_server_name" {
  value = module.database.database_server_name
}

output "database_name" {
  value = module.database.database_name
}

output "database_fqdn" {
  value = module.database.database_fqdn
}
