data "alicloud_zones" "default" {
  available_disk_category     = "cloud_efficiency"
  available_resource_creation = "VSwitch"
}

variable "name" {
  default = "terraform-vpc"
}

# Create a new ECS instance for VPC
resource "alicloud_vpc" "vpc" {
  vpc_name   = var.name
  cidr_block = "172.17.0.0/16"
  tags = {
    Owner = "terraform"
  }
}

resource "alicloud_vswitch" "vswitch-1a" {
  vpc_id       = alicloud_vpc.vpc.id
  cidr_block   = "172.17.0.0/24"
  zone_id      = data.alicloud_zones.default.zones.0.id
  vswitch_name = "terrafform_vswitch-1a"
}

resource "alicloud_vswitch" "vswitch-1b" {
  vpc_id       = alicloud_vpc.vpc.id
  cidr_block   = "172.17.1.0/24"
  zone_id      = data.alicloud_zones.default.zones.1.id
  vswitch_name = "terrafform_vswitch-1b"
}

resource "alicloud_vswitch" "vswitch-1c" {
  vpc_id       = alicloud_vpc.vpc.id
  cidr_block   = "172.17.2.0/24"
  zone_id      = data.alicloud_zones.default.zones.2.id
  vswitch_name = "terrafform_vswitch-1c"
}