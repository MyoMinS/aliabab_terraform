output "instance_id" {
    value = alicloud_instance.this.id
}

output "public_ip" {
    value = try(alicloud_instance.this.public_ip, null)
}

output "private_ip" {
    value = try(alicloud_instance.this.nat_ip || alicloud_instance.this.private_ip, null)
}