resource "alicloud_instance" "this" {
    for_each = { for k, v in { "instance" = {}} : k => v } == {} ? { "default" = {} } : { "default" = {} }
    # Alicloud provider's alicloud_instance can't be easily created with for_each inside module when module itself is already for_each.
    # To simplify, this module is intended to be instantiated per instance (we call it with for_each in root), so we only create a single resource here.

    instance_type = var.instance_type
    image_id = var.image_id
    vswitch_id = var.vswitch_id

    security_groups = var.security_group_ids

    system_disk_category = var.system_disk_category
    internet_max_bandwidth_out = var.internet_max_bandwidth_out

    instance_name = var.name

    user_data = var.user_data

    tags = var.tags
}

# If you need an elastic IP, attach it using alicloud_eip and alicloud_eip_association
resource "alicloud_eip" "this" {
    count = 0
    name = "${var.name}-eip"
    bandwidth = 1
}

resource "alicloud_eip_association" "this" {
    count = 0
    instance_id = alicloud_instance.this.id
    allocation_id = alicloud_eip.this.id
}
