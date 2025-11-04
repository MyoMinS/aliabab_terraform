# Configure the AliCloud Provider
provider "alicloud" {
  # If not set, cn-beijing will be used.
  region = "ap-southeast-1"
}

data "alicloud_images" "ubuntu_22" {
  # Filters for images owned by "system" (Alibaba Cloud public images)
  owners = "system"

  # Uses a regular expression to find Ubuntu 22.04 LTS images
  name_regex = "^ubuntu_22_04.*x64"

  # Sorts the results and picks the most recent one
  most_recent = true
}

output "ubuntu_22_image_id" {
  value = data.alicloud_images.ubuntu_22.ids[0]
}

variable "name" {
  default = "RoyalSky-ERP-20251101"
}

# Create a new Security in a VPC
resource "alicloud_security_group" "this" {
  security_group_name = var.name
  description = var.name
  vpc_id      = "vpc-t4nv4nulvv2ol66ehvl3k"
}

# Example common ingress rules (SSH + ICMP + HTTP)
resource "alicloud_security_group_rule" "ssh" {
    type = "ingress"
    ip_protocol = "tcp"
    #nic_type = "intranet"
    port_range = "22/22"
    priority = 1
    policy = "accept"
    security_group_id = alicloud_security_group.this.id
    cidr_ip = "0.0.0.0/0"
}

resource "alicloud_security_group_rule" "http" {
    type = "ingress"
    ip_protocol = "tcp"
    #nic_type = "intranet"
    port_range = "80/80"
    priority = 2
    policy = "accept"
    security_group_id = alicloud_security_group.this.id
    cidr_ip = "0.0.0.0/0"
}

resource "alicloud_security_group_rule" "https" {
    type = "ingress"
    ip_protocol = "tcp"
    #nic_type = "intranet"
    port_range = "443/443"
    priority = 3
    policy = "accept"
    security_group_id = alicloud_security_group.this.id
    cidr_ip = "0.0.0.0/0"
}

resource "alicloud_security_group_rule" "icmp" {
    type = "ingress"
    ip_protocol = "icmp"
    #nic_type = "intranet"
    priority = 4
    policy = "accept"
    security_group_id = alicloud_security_group.this.id
    cidr_ip = "0.0.0.0/0"
}

resource "alicloud_security_group_rule" "odoo" {
    type = "ingress"
    ip_protocol = "tcp"
    #nic_type = "intranet"
    priority = 5
    port_range = "8070/8090"
    policy = "accept"
    security_group_id = alicloud_security_group.this.id
    cidr_ip = "0.0.0.0/0"
}

data "alicloud_zones" "default" {
  available_disk_category     = "cloud_efficiency"
  available_resource_creation = "VSwitch"
}

resource "alicloud_instance" "instance" {

  instance_name              = var.name
  instance_type              = "ecs.g9i.2xlarge"
  system_disk_size = "200"
  system_disk_category       = "cloud_efficiency"
  system_disk_name           = var.name
  system_disk_description    = "system_disk_description"
  image_id                   = data.alicloud_images.ubuntu_22.ids[0]
  availability_zone = data.alicloud_zones.default.zones.0.id
  security_groups   = alicloud_security_group.this.*.id
  vswitch_id                 = "vsw-t4nostwhj99be42a7uxgc"
  internet_max_bandwidth_out = 5
  internet_charge_type       = "PayByTraffic"
  key_name = "royalsky-keypair"
  tags = {
    Name = var.name
    CreatedBy = "Terraform"
    Customer = "RoyalSky"
    Environment = "Production"
    Application = "Odoo"
    Team = "DevOps"
    RoyalSky = "ERP"
  }

}