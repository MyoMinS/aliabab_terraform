output "vpc_id" {
value = module.network.vpc_id
}

output "vswitch_id" {
value = module.network.vswitch_id
}

output "security_group_id" {
value = module.network.security_group_id
}

# Per-instance outputs (for_each) - flattened map
output "ecs_instances_public_ips" {
value = { for k, m in module.ecs : k => m.public_ip }
}