variable "name" {
    type = string
}

variable "instance_type" {
    type = string
}

variable "image_id" {
    type = string
}

variable "vswitch_id" {
    type = string
}

variable "security_group_ids" {
    type = list(string)
}

variable "system_disk_category" {
    type = string
    default = "cloud_efficiency"
}

variable "internet_max_bandwidth_out" {
    type = number
    default = 1
}

variable "user_data" {
    type = string
    default = null
}

variable "tags" {
    type = map(string)
    default = {}
}