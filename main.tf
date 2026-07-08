locals {
  common_tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "neeraj.kumar"
    ExpirationDate = "2024-12-31"
    Environment    = "Learning"
  }
}

module "rgroup" {
  source   = "./modules/rgroup-n01682844"
  prefix   = var.prefix
  location = var.location
  tags     = local.common_tags
}

module "network" {
  source              = "./modules/network-n01682844"
  prefix              = var.prefix
  location            = var.location
  resource_group_name = module.rgroup.resource_group_name
  tags                = local.common_tags
}
module "common" {
  source              = "./modules/common-n01682844"
  prefix              = var.prefix
  location            = var.location
  resource_group_name = module.rgroup.resource_group_name
  tags                = local.common_tags
}
module "vmlinux" {
  source              = "./modules/vmlinux-n01682844"
  prefix              = var.prefix
  location            = var.location
  resource_group_name = module.rgroup.resource_group_name
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_uri
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  tags                = local.common_tags
}
module "vmwindows" {
  source              = "./modules/vmwindows-n01682844"
  prefix              = var.prefix
  location            = var.location
  resource_group_name = module.rgroup.resource_group_name
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_uri
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  tags                = local.common_tags
}
module "datadisk" {
  source              = "./modules/datadisk-n01682844"
  prefix              = var.prefix
  location            = var.location
  resource_group_name = module.rgroup.resource_group_name

  vm_ids = concat(
    module.vmlinux.linux_vm_ids,
    [module.vmwindows.windows_vm_id]
  )

  tags = local.common_tags
}
module "loadbalancer" {
  source              = "./modules/loadbalancer-n01682844"
  prefix              = var.prefix
  location            = var.location
  resource_group_name = module.rgroup.resource_group_name
  linux_nic_ids       = module.vmlinux.linux_nic_ids
  tags                = local.common_tags
}
module "database" {
  source              = "./modules/database-n01682844"
  prefix              = var.prefix
  location            = var.location
  database_location   = var.database_location
  resource_group_name = module.rgroup.resource_group_name
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  tags                = local.common_tags
}
