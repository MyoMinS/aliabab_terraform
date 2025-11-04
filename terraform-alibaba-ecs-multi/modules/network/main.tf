resource "alicloud_vpc" "this" {
  name = "${var.name_prefix}-vpc"
  cidr_block = var.cidr_block
}

resource "alicloud_vswitch" "this" {
  name = "${var.name_prefix}-vswitch"
  vpc_id = alicloud_vpc.this.id
  cidr_block = var.vswitch_cidr
  zone_id = data.alicloud_zones.available.zones[0].id
}

data "alicloud_zones" "available" {}

# Simple security group with typical inbound rules placeholder
resource "alicloud_security_group" "this" {
  name = "${var.name_prefix}-sg"
  description = "Managed by Terraform"
  vpc_id = alicloud_vpc.this.id
}

# Example common ingress rules (SSH + ICMP + HTTP)
resource "alicloud_security_group_rule" "ssh" {
  type = "ingress"
  ip_protocol = "tcp"
  nic_type = "internet"
  port_range = "22/22"
  priority = 1
  policy = "accept"
  security_group_id = alicloud_security_group.this.id
  cidr_ip = "0.0.0.0/0"
}

resource "alicloud_security_group_rule" "http" {
  type = "ingress"
  ip_protocol = "tcp"
  nic_type = "internet"
  port_range = "80/80"
  priority = 2
  policy = "accept"
  security_group_id = alicloud_security_group.this.id
  cidr_ip = "0.0.0.0/0"
}

resource "alicloud_security_group_rule" "icmp" {
  type = "ingress"
  ip_protocol = "icmp"
  nic_type = "internet"
  priority = 3
  policy = "accept"
  security_group_id = alicloud_security_group.this.id
  cidr_ip = "0.0.0.0/0"
}