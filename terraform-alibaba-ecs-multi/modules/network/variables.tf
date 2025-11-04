# variables for network module
variable "name_prefix" {
    type = string
}

variable "cidr_block" {
    type = string
}

variable "vswitch_cidr" {
    type = string
}

variable "region" {
    type = string
    default = null
}