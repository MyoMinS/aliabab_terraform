terraform {
required_providers {
    alicloud = {
        source = "aliyun/alicloud"
        #version = ">=1.160.0"
    }
}
    required_version = ">= 1.5.0"
    # ✅ Remote state backend using Alibaba Cloud OSS
    #backend "oss" {
    #    bucket = "my-tf-state"
    #    key = "network/terraform.tfstate"
    #    region = "ap-southeast-1"
    #    prefix = "tfstate/"
    #}
}

provider "alicloud" {
    # Recommend using environment variables: ALICLOUD_ACCESS_KEY, ALICLOUD_SECRET_KEY
    # Optionally region can be set here or via variable.
    region = var.region
}
