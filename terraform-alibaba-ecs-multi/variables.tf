variable "region" {
type = string
  default = "ap-southeast-1"
  description = "Alibaba Cloud region"
}

variable "name_prefix" {
  type = string
  default = "demo"
}

variable "vpc_cidr_block" {
  type = string
  default = "10.0.0.0/16"
}

variable "vswitch_cidr_block" {
  type = string
  default = "10.0.1.0/24"
}

# Map of ECS instances you want to create; this allows you to add new entries later with different specs
# Example structure:
# ecs_instances = {
# web-1 = { instance_type = "ecs.c6.large", image_id = "centos_7_x64_20G_alibase_20220322.vhd", internet_max_bandwidth_out = 5 }
# db-1 = { instance_type = "ecs.c6.xlarge", image_id = "centos_7_x64_20G_alibase_20220322.vhd", system_disk_category = "cloud_ssd" }
# }
variable "ecs_instances" {
  type = map(object({
    instance_type = string
    image_id = string
    system_disk_category = optional(string)
    internet_max_bandwidth_out = optional(number)
    user_data = optional(string)
    tags = optional(map(string))
    }))
  default = {}
}