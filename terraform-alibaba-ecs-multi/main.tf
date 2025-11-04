# Create network resources (VPC, VSwitch, SG)
module "network" {
  source = "./modules/network"
  name_prefix = var.name_prefix
  cidr_block = var.vpc_cidr_block
  vswitch_cidr= var.vswitch_cidr_block
  region = var.region
}

# Create ecs instances from a map. Add entries to var.ecs_instances to create more
module "ecs" {
  source = "./modules/ecs"
  for_each = var.ecs_instances
  name = each.key
  instance_type = each.value.instance_type
  image_id = each.value.image_id
  vswitch_id = module.network.vswitch_id
  security_group_ids = [module.network.security_group_id]
  system_disk_category = lookup(each.value, "system_disk_category", "cloud_efficiency")
  internet_max_bandwidth_out = lookup(each.value, "internet_max_bandwidth_out", 1)
  user_data = lookup(each.value, "user_data", null)
  tags = merge({ "Project" = var.name_prefix }, lookup(each.value, "tags", {}))
}